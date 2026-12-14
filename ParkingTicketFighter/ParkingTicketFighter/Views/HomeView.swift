import SwiftUI
import SwiftData

/// Home. The front page. Mirrors the approved flow's Home states:
/// open tickets with money at risk up top, the lifetime money saved,
/// and the friendly empty state when there are no tickets yet.
/// Tickets come from the SwiftData store (`@Query`), so the totals
/// always reflect what is actually saved.
///
/// Editorial Brief: the masthead is the newspaper nameplate at the
/// top, headlines are declarative serif, money and deadlines use
/// tabular numerals, deadlines are red marginalia, status is small
/// caps text. Paper white always. No glass, no rounded cards.
struct HomeView: View {
    let onAddTicket: () -> Void
    @Query private var tickets: [Ticket]
    @State private var resultTicket: Ticket?

    private var openTickets: [Ticket] {
        tickets.filter { $0.status.isOpen }
    }

    /// Money still at risk across the open tickets.
    private var totalAtRisk: Double {
        openTickets.reduce(0) { $0 + $1.amountAtRisk }
    }

    /// Lifetime money saved by dismissed tickets.
    private var totalSaved: Double {
        tickets.reduce(0) { $0 + $1.amountSaved }
    }

    /// Filed tickets whose day-30 result check-in is due (S15).
    private var dueResultTickets: [Ticket] {
        tickets.filter { $0.resultCheckDue }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Masthead()

                        header

                        if tickets.isEmpty {
                            emptyState
                        } else if openTickets.isEmpty {
                            allClearState
                        } else {
                            summaryPanel
                            resultCheckInList
                            openTicketList
                        }
                    }
                    .padding()
                }
                .contentMargins(.bottom, 16)
            }
            .toolbar(.hidden, for: .navigationBar)
            .sheet(item: $resultTicket) { ticket in
                ResultCheckInView(ticket: ticket, lifetimeSaved: totalSaved)
            }
        }
    }

    /// Home with all tickets resolved: "All clear. Nothing open."
    /// plus the lifetime money saved total.
    private var allClearState: some View {
        BriefPanel {
            VStack(alignment: .leading, spacing: 8) {
                Text("All clear. Nothing open.")
                    .font(.briefHeadline(20, relativeTo: .title3))
                Text("Lifetime saved: \(Money.format(totalSaved)).")
                    .font(.subheadline.weight(.semibold))
                Text("Every ticket is resolved.")
                    .foregroundStyle(.ink.opacity(0.7))
            }
            AppPrimaryButton(title: "Add a ticket", systemImage: "plus", action: onAddTicket)
        }
    }

    /// Day-30 result check-ins that are due, one card each (S15).
    private var resultCheckInList: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(dueResultTickets) { ticket in
                BriefPanel {
                    VStack(alignment: .leading, spacing: 8) {
                        Kicker(text: "Your result, ticket \(ticket.number)")
                        Text("Did your letter arrive?")
                            .font(.briefHeadline(20, relativeTo: .title3))
                        AppPrimaryButton(title: "Record my result", systemImage: "envelope.fill") {
                            resultTicket = ticket
                        }
                    }
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("You paid. They ticketed you anyway.")
                .font(.briefHeadline(28, relativeTo: .title2))
            Text("Fight it in about 10 minutes.")
                .font(.subheadline)
                .foregroundStyle(.ink.opacity(0.7))
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            BriefPanel {
                VStack(alignment: .leading, spacing: 8) {
                    Text("No tickets yet. Good.")
                        .font(.briefHeadline(20, relativeTo: .title3))
                    Text("When one shows up, start here.")
                        .foregroundStyle(.ink.opacity(0.7))
                }
            }
            AppPrimaryButton(title: "Add a ticket", systemImage: "plus", action: onAddTicket)
        }
    }

    /// Money at risk and the nearest deadline, on a dark panel
    /// (Option A, November 22, 2026). Warm near-black ground, paper
    /// text, the deadline in bright pink-red. The amount is large
    /// serif with tabular numerals.
    private var summaryPanel: some View {
        DarkBriefPanel {
            VStack(alignment: .leading, spacing: 8) {
                Kicker(text: "Money at risk", dark: true)
                Text(Money.format(totalAtRisk))
                    .font(.briefTitle(40, relativeTo: .largeTitle))
                    .monospacedDigit()
                    .foregroundStyle(.paper)
                if let next = openTickets.min(by: { $0.contestDeadline < $1.contestDeadline }) {
                    DeadlineCaps(text: "Contest by \(next.contestDeadline.formatted(date: .abbreviated, time: .omitted)) for ticket \(next.number)", dark: true)
                }
                Text("\(openTickets.count) open ticket(s). Filing freezes penalties while you wait on a result.")
                    .font(.footnote)
                    .foregroundStyle(.paper.opacity(0.7))
                if totalSaved > 0 {
                    Text("Lifetime saved: \(Money.format(totalSaved)).")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.paper)
                }
            }
        }
    }

    private var openTicketList: some View {
        VStack(alignment: .leading, spacing: 0) {
            Kicker(text: "Open tickets")
                .padding(.bottom, 8)
            ForEach(openTickets) { ticket in
                NavigationLink(value: ticket) {
                    TicketRow(ticket: ticket)
                }
                .buttonStyle(.plain)
            }
        }
        .navigationDestination(for: Ticket.self) { ticket in
            TicketDetailView(ticket: ticket)
        }
    }
}

/// One ticket row: number, zone, verdict in small caps, contest
/// deadline in red. Ruled with a hairline below it. Verdicts carry
/// words, never color alone, and never a pill.
struct TicketRow: View {
    let ticket: Ticket

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .top) {
                    Text(ticket.number)
                        .font(.briefHeadline(20, relativeTo: .title3))
                    Spacer()
                    StatusCaps(text: ticket.verdict.rawValue)
                }
                Text("Zone \(ticket.zone), \(ticket.location). Issued \(ticket.issueDate.formatted(date: .abbreviated, time: .shortened)).")
                    .font(.subheadline)
                    .foregroundStyle(.ink.opacity(0.7))
                VStack(alignment: .leading, spacing: 2) {
                    DeadlineCaps(text: "Contest by \(ticket.contestDeadline.formatted(date: .abbreviated, time: .omitted))")
                    Text("or the fine steps up to \(Money.format(ticket.fineLater)).")
                        .font(.footnote.weight(.medium))
                }
            }
            .padding(.vertical, 12)
            Divider()
                .background(Color.ink.opacity(0.2))
        }
    }
}

#Preview {
    HomeView(onAddTicket: {})
        .modelContainer(for: [Ticket.self, EvidenceItem.self], inMemory: true)
}

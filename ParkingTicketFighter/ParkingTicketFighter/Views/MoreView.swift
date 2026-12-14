import SwiftUI

/// Account, Detroit filing resources, and a walkthrough for testers.
///
/// Editorial Brief: paper white, ruled rows, kickers, serif headlines.
struct MoreView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        accountSection
                        filingSection
                        howItWorksSection
                        aboutSection
                    }
                    .padding()
                }
                .contentMargins(.bottom, 16)
            }
            .navigationTitle("More")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var accountSection: some View {
        BriefPanel {
            VStack(alignment: .leading, spacing: 0) {
                Kicker(text: "Account")
                    .padding(.bottom, 8)
                NavigationLink {
                    AccountView()
                } label: {
                    HStack {
                        Label("Account", systemImage: "apple.logo")
                            .font(.headline)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.ink.opacity(0.5))
                    }
                    .foregroundStyle(.ink)
                }
            }
        }
    }

    private var filingSection: some View {
        BriefPanel {
            VStack(alignment: .leading, spacing: 0) {
                Kicker(text: "Detroit filing routes")
                    .padding(.bottom, 8)
                ForEach(DetroitFacts.filingRoutes, id: \.title) { route in
                    RuledRow(label: route.title) {
                        Text(route.detail).font(.subheadline)
                    }
                }
                RuledRow(label: "Phone") {
                    Text(DetroitFacts.phone).font(.subheadline)
                }
                Text(DetroitFacts.resultByMailNote)
                    .font(.footnote)
                    .foregroundStyle(.ink.opacity(0.7))
                    .padding(.top, 8)
            }
        }
    }

    private var howItWorksSection: some View {
        BriefPanel {
            VStack(alignment: .leading, spacing: 0) {
                Kicker(text: "How it works")
                    .padding(.bottom, 8)
                NavigationLink {
                    HowItWorksView()
                } label: {
                    HStack {
                        Label("How it works", systemImage: "list.number")
                            .font(.headline)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.ink.opacity(0.5))
                    }
                    .foregroundStyle(.ink)
                }
                .padding(.vertical, 8)
                Divider()
                    .background(Color.ink.opacity(0.2))
                NavigationLink {
                    FilingInstructionsView()
                } label: {
                    HStack {
                        Label("Filing instructions", systemImage: "doc.text.fill")
                            .font(.headline)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.ink.opacity(0.5))
                    }
                    .foregroundStyle(.ink)
                }
                .padding(.vertical, 8)
            }
        }
    }

    private var aboutSection: some View {
        Text("Beat the Meter helps you prepare a Detroit parking ticket packet. The app doesn’t charge you or file on your behalf. Guidance only, not legal advice.")
            .font(.footnote)
            .foregroundStyle(.ink.opacity(0.7))
    }
}

/// A short overview of the ticket workflow.
struct HowItWorksView: View {
    var body: some View {
        ZStack {
            Color.paper.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    BriefPanel {
                        VStack(alignment: .leading, spacing: 12) {
                            Kicker(text: "How it works")
                            stepRow(icon: "camera.fill", title: "Snap the ticket", detail: "Take a photo, upload one, or type the ticket number.")
                            stepRow(icon: "folder.fill", title: "Add your proof", detail: "Your paid session, your card charge, anything else that shows you paid.")
                            stepRow(icon: "doc.richtext.fill", title: "Get your packet", detail: "Preview or share a PDF with your statement and evidence.")
                            stepRow(icon: "checkmark.circle", title: "File and track it", detail: "File it yourself, then mark it as filed and record the result in My Tickets.")
                        }
                    }
                }
                .padding()
            }
            .contentMargins(.bottom, 16)
        }
        .navigationTitle("How it works")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func stepRow(icon: String, title: String, detail: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.ink)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                Text(detail).font(.subheadline).foregroundStyle(.ink.opacity(0.7))
            }
        }
    }
}

/// S12, Filing instructions. The exact Detroit steps, in order.
struct FilingInstructionsView: View {
    var body: some View {
        ZStack {
            Color.paper.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    BriefPanel {
                        VStack(alignment: .leading, spacing: 8) {
                            Kicker(text: "File your packet one of three ways")
                            ForEach(Array(DetroitFacts.filingRoutes.enumerated()), id: \.offset) { index, route in
                                Text("\(index + 1). \(route.title): \(route.detail)")
                                    .font(.subheadline)
                            }
                            Text("Questions: \(DetroitFacts.phone).")
                                .font(.subheadline)
                            Text("Keep your confirmation or mailing receipt photo with the ticket. Filing freezes penalties while the review is pending.")
                                .font(.footnote)
                                .foregroundStyle(.ink.opacity(0.7))
                        }
                    }
                }
                .padding()
            }
            .contentMargins(.bottom, 16)
        }
        .navigationTitle("Filing")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    MoreView()
}

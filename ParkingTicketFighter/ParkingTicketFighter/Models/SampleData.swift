import Foundation

#if DEBUG
/// A fictional fixture for Xcode previews only. Never saved at launch.
enum SampleData {
    static let appFailureTicket = Ticket(
        number: "DEMO0001",
        issueDate: Date(),
        zone: "000",
        location: "Example Street",
        plate: "DEMO000",
        code: "821",
        fineNow: 22.50,
        fineLater: 45.00,
        paidAnswer: .triedToPay,
        verdict: .worthFiling,
        status: .notFiled
    )
}
#endif

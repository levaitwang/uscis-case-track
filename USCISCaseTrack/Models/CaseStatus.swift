import Foundation

struct CaseStatus: Equatable, Identifiable, Decodable {
    let id: UUID
    let receiptNumber: String
    let statusTitle: String
    let details: String
    let lastUpdated: Date

    init(
        id: UUID = UUID(),
        receiptNumber: String,
        statusTitle: String,
        details: String,
        lastUpdated: Date
    ) {
        self.id = id
        self.receiptNumber = receiptNumber
        self.statusTitle = statusTitle
        self.details = details
        self.lastUpdated = lastUpdated
    }

    private enum CodingKeys: String, CodingKey {
        case id
        case receiptNumber
        case statusTitle
        case details
        case lastUpdated
    }
}

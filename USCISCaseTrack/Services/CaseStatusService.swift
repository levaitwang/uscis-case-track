import Foundation

protocol CaseStatusService {
    func fetchStatus(for receiptNumber: String) async throws -> CaseStatus
}

struct StubCaseStatusService: CaseStatusService {
    func fetchStatus(for receiptNumber: String) async throws -> CaseStatus {
        try await Task.sleep(nanoseconds: 500_000_000)
        return CaseStatus(
            receiptNumber: receiptNumber,
            statusTitle: "Case Was Received",
            details: "We received your Form I-130 and sent you a receipt notice. Follow the case online to stay informed.",
            lastUpdated: Date()
        )
    }
}

struct NetworkCaseStatusService: CaseStatusService {
    let baseURL: URL

    func fetchStatus(for receiptNumber: String) async throws -> CaseStatus {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false)
        components?.path = "/case/status"
        components?.queryItems = [
            URLQueryItem(name: "receiptNumber", value: receiptNumber)
        ]

        guard let url = components?.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(CaseStatus.self, from: data)
    }
}

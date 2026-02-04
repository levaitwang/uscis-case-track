import Foundation

@MainActor
final class CaseStatusViewModel: ObservableObject {
    @Published var receiptNumber: String = ""
    @Published var caseStatus: CaseStatus?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: CaseStatusService

    init(service: CaseStatusService) {
        self.service = service
    }

    func fetchStatus() async {
        errorMessage = nil
        caseStatus = nil
        let trimmedNumber = receiptNumber.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedNumber.isEmpty else {
            errorMessage = "Please enter a receipt number."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            caseStatus = try await service.fetchStatus(for: trimmedNumber)
        } catch {
            errorMessage = "Unable to load status. Check your connection or try again."
        }
    }
}

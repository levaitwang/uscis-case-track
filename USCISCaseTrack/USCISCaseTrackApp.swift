import SwiftUI

@main
struct USCISCaseTrackApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: CaseStatusViewModel(service: StubCaseStatusService()))
        }
    }
}

import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: CaseStatusViewModel

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Track your USCIS case")
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text("Enter your receipt number to get the latest status. You can save it in your own app later.")
                        .font(.body)
                        .foregroundColor(.secondary)

                    TextField("Receipt Number", text: $viewModel.receiptNumber)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()

                    Button {
                        Task {
                            await viewModel.fetchStatus()
                        }
                    } label: {
                        HStack {
                            if viewModel.isLoading {
                                ProgressView()
                            }
                            Text(viewModel.isLoading ? "Loading" : "Check Status")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(viewModel.isLoading)

                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.footnote)
                    }

                    if let caseStatus = viewModel.caseStatus {
                        CaseStatusCard(caseStatus: caseStatus)
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("USCIS Tracker")
        }
    }
}

struct CaseStatusCard: View {
    let caseStatus: CaseStatus

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(caseStatus.statusTitle)
                .font(.headline)

            Text("Receipt: \(caseStatus.receiptNumber)")
                .font(.subheadline)
                .foregroundColor(.secondary)

            Text(caseStatus.details)
                .font(.body)

            Text("Updated \(caseStatus.lastUpdated.formatted(date: .abbreviated, time: .shortened))")
                .font(.footnote)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView(viewModel: CaseStatusViewModel(service: StubCaseStatusService()))
}

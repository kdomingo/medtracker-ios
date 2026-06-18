import SwiftUI

struct MedListScreen: View {
    @StateObject var viewModel: MedListViewModel
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading Medications...")
                } else if viewModel.meds.isEmpty {
                    VStack {
                        Image(systemName: "pills")
                            .font(.system(size: 64))
                            .foregroundColor(.gray)
                        Text("No medications found.")
                            .foregroundColor(.gray)
                            .padding(.top)
                    }
                } else {
                    List(viewModel.meds) { med in
                        VStack(alignment: .leading) {
                            Text(med.name)
                                .font(.headline)
                            Text("\(med.doseAmount, specifier: "%.1f") \(med.doseUnit)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("MedTracker")
            .searchable(text: $viewModel.searchQuery, prompt: "Search Medications")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        // Navigate to Add Medication
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

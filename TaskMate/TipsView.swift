import SwiftUI

struct TipsView: View {
    @ObservedObject var viewModel: TipsViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    VStack(spacing: 12) {
                        ProgressView()
                        Text("Loading from API…")
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Image(systemName: "wifi.exclamationmark")
                            .font(.system(size: 36))
                            .foregroundStyle(.secondary)

                        Text("Failed to load")
                            .font(.headline)

                        Text(error)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)

                        Button("Try Again") {
                            Task { await viewModel.fetch() }
                        }
                        .buttonStyle(.bordered)
                    }
                    .padding()
                } else {
                    List(viewModel.todos) { todo in
                        HStack(spacing: 12) {
                            Image(systemName: todo.completed ? "checkmark.seal.fill" : "lightbulb")
                                .foregroundStyle(.secondary)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(todo.title.capitalized)
                                    .font(.body)

                                Text(todo.completed ? "Completed sample" : "Idea / Tip sample")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Tips")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await viewModel.fetch() }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .onAppear {
                if viewModel.todos.isEmpty && viewModel.errorMessage == nil {
                    Task { await viewModel.fetch() }
                }
            }
        }
    }
}
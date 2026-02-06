import SwiftUI

struct TaskListView: View {
    @ObservedObject var viewModel: TaskListViewModel

    @State private var showingAddSheet = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.visibleTasks.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "tray")
                            .font(.system(size: 40))
                            .foregroundStyle(.secondary)
                        Text("No tasks yet")
                            .font(.headline)
                        Text("Tap + to add your first task.")
                            .foregroundStyle(.secondary)

                        Button("Add Demo Tasks") {
                            viewModel.seedDemoIfEmpty()
                        }
                        .buttonStyle(.bordered)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(viewModel.visibleTasks) { task in
                            NavigationLink {
                                TaskDetailView(viewModel: viewModel, task: task)
                            } label: {
                                TaskRowView(task: task) {
                                    withAnimation(.spring(response: 0.25, dampingFraction: 0.8)) {
                                        viewModel.toggleDone(id: task.id)
                                    }
                                }
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    viewModel.deleteTask(id: task.id)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Search tasks")
            .safeAreaInset(edge: .top) {
                filtersBar
                    .padding(.horizontal)
                    .padding(.top, 4)
                    .background(.ultraThinMaterial)
            }
            .sheet(isPresented: $showingAddSheet) {
                AddEditTaskView(viewModel: viewModel, mode: .add(task: nil))
            }
            .alert("Error", isPresented: $viewModel.showingError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.errorMessage ?? "Unknown error")
            }
        }
    }

    private var filtersBar: some View {
        VStack(spacing: 10) {
            Picker("Filter", selection: $viewModel.filter) {
                ForEach(TaskFilter.allCases) { f in
                    Text(f.rawValue).tag(f)
                }
            }
            .pickerStyle(.segmented)

            HStack {
                Text("Category:")
                    .foregroundStyle(.secondary)

                Menu {
                    Button("All") { viewModel.selectedCategory = nil }
                    ForEach(Category.allCases) { cat in
                        Button(cat.rawValue) { viewModel.selectedCategory = cat }
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text(viewModel.selectedCategory?.rawValue ?? "All")
                        Image(systemName: "chevron.down")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()
            }
        }
    }
}
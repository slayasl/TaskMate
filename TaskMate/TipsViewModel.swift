import Foundation

@MainActor
final class TipsViewModel: ObservableObject {
    @Published private(set) var todos: [RemoteTodo] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil

    private let apiService: APIService

    init(apiService: APIService) {
        self.apiService = apiService
    }

    func fetch() async {
        isLoading = true
        errorMessage = nil

        do {
            let data = try await apiService.fetchTodos(limit: 15)
            todos = data
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Unknown error"
            todos = []
        }

        isLoading = false
    }
}
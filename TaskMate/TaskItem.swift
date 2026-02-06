import Foundation

struct TaskItem: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var details: String?
    var category: Category
    var isDone: Bool
    var createdAt: Date
    var dueDate: Date?

    init(
        id: UUID = UUID(),
        title: String,
        details: String? = nil,
        category: Category = .other,
        isDone: Bool = false,
        createdAt: Date = Date(),
        dueDate: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.details = details
        self.category = category
        self.isDone = isDone
        self.createdAt = createdAt
        self.dueDate = dueDate
    }
}
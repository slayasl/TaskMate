import Foundation

protocol TaskStore {
    func load() throws -> [TaskItem]
    func save(_ tasks: [TaskItem]) throws
}
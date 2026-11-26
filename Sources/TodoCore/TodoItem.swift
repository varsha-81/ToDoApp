import Foundation

public struct TodoItem: Identifiable, Equatable {
    public let id: UUID
    public var title: String
    public var isCompleted: Bool

    public init(id: UUID = UUID(), title: String, isCompleted: Bool = false){
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }

    /// creating an item and checking if task name is nil or not
    public static func make(title: String) -> TodoItem? {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : TodoItem(title: trimmed)
    }
}
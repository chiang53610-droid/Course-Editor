import Foundation
import SwiftData

@Model
final class Course {
    var id: UUID
    var name: String
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Chapter.course)
    var chapters: [Chapter]?

    init(name: String, createdAt: Date = Date()) {
        self.id = UUID()
        self.name = name
        self.createdAt = createdAt
    }

    /// Chapters sorted by sortOrder
    var sortedChapters: [Chapter] {
        (chapters ?? []).sorted { $0.sortOrder < $1.sortOrder }
    }
}

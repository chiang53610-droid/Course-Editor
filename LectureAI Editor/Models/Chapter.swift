import Foundation
import SwiftData

@Model
final class Chapter {
    var id: UUID
    var title: String
    var sortOrder: Int

    var course: Course?

    @Relationship(deleteRule: .cascade, inverse: \Lesson.chapter)
    var lessons: [Lesson]?

    init(title: String, sortOrder: Int, lessons: [Lesson] = []) {
        self.id = UUID()
        self.title = title
        self.sortOrder = sortOrder
        self.lessons = lessons
    }

    /// Lessons sorted by lessonNumber
    var sortedLessons: [Lesson] {
        (lessons ?? []).sorted { $0.lessonNumber < $1.lessonNumber }
    }
}

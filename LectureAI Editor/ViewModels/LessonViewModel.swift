import Foundation
import SwiftData

@Observable
class LessonViewModel {

    var context: ModelContext
    var chapter: Chapter
    var lessons: [Lesson] = []

    init(context: ModelContext, chapter: Chapter) {
        self.context = context
        self.chapter = chapter
        fetchLessons()
    }

    func fetchLessons() {
        lessons = (chapter.lessons ?? []).sorted {
            $0.lessonNumber < $1.lessonNumber
        }
    }

    func addLesson() {
        let nextNumber = (lessons.map { $0.lessonNumber }.max() ?? 0) + 1

        let newLesson = Lesson(
            lessonNumber: nextNumber,
            title: nil,
            videoURL: nil,
            subtitleText: "",
            audioNarrationURL: nil,
            createdAt: Date()
        )

        newLesson.chapter = chapter

        context.insert(newLesson)
        save()
    }

    func deleteLesson(at offsets: IndexSet) {
        for index in offsets {
            context.delete(lessons[index])
        }
        save()
    }

    private func save() {
        do {
            try context.save()
            fetchLessons()
        } catch {
            print("Save error: \(error)")
        }
    }
}

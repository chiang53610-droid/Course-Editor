import Foundation
import SwiftData

@Observable
class ChapterViewModel {

    var context: ModelContext
    var course: Course
    var chapters: [Chapter] = []

    init(context: ModelContext, course: Course) {
        self.context = context
        self.course = course
        fetchChapters()
    }

    func fetchChapters() {
        chapters = (course.chapters ?? []).sorted {
            $0.sortOrder < $1.sortOrder
        }
    }

    func addChapter(title: String) {
        let newChapter = Chapter(
            title: title,
            sortOrder: chapters.count,
            lessons: []
        )
        newChapter.course = course

        context.insert(newChapter)
        save()
    }

    func deleteChapter(at offsets: IndexSet) {
        for index in offsets {
            context.delete(chapters[index])
        }
        save()
    }

    func move(from source: IndexSet, to destination: Int) {
        chapters.move(fromOffsets: source, toOffset: destination)
        for (index, chapter) in chapters.enumerated() {
            chapter.sortOrder = index
        }
        save()
    }

    private func save() {
        do {
            try context.save()
            fetchChapters()
        } catch {
            print("Save error: \(error)")
        }
    }
}

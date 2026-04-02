import Foundation
import SwiftData

@Observable
class CourseViewModel {

    var context: ModelContext
    var courses: [Course] = []

    init(context: ModelContext) {
        self.context = context
        fetchCourses()
    }

    func fetchCourses() {
        do {
            let descriptor = FetchDescriptor<Course>(
                sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
            )
            courses = try context.fetch(descriptor)
        } catch {
            print("Failed to fetch courses: \(error)")
        }
    }

    func addCourse(name: String) {
        let newCourse = Course(name: name, createdAt: Date())
        context.insert(newCourse)
        save()
    }

    func deleteCourse(at offsets: IndexSet) {
        for index in offsets {
            context.delete(courses[index])
        }
        save()
    }

    func renameCourse(course: Course, newName: String) {
        course.name = newName
        save()
    }

    private func save() {
        do {
            try context.save()
            fetchCourses()
        } catch {
            print("Save error: \(error)")
        }
    }
}

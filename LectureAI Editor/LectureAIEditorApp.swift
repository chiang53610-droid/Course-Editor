import SwiftUI
import SwiftData

@main
struct LectureAIEditorApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Course.self, Chapter.self, Lesson.self])
    }
}

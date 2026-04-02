import SwiftUI

/// Root view — delegates to CourseListView.
struct ContentView: View {
    var body: some View {
        CourseListView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Course.self, Chapter.self, Lesson.self], inMemory: true)
}

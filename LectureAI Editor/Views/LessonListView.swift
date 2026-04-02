import SwiftUI
import SwiftData

struct LessonListView: View {

    var chapter: Chapter

    @Environment(\.modelContext) private var context
    @State private var viewModel: LessonViewModel?

    var body: some View {
        List {
            ForEach(viewModel?.lessons ?? []) { lesson in
                NavigationLink(destination: Text("Lesson Detail Coming Soon")) {
                    Text("第 \(lesson.lessonNumber) 課")
                }
            }
            .onDelete { indexSet in
                viewModel?.deleteLesson(at: indexSet)
            }
        }
        .navigationTitle(chapter.title)
        .toolbar {
            Button("+") {
                viewModel?.addLesson()
            }
        }
        .onAppear {
            if viewModel == nil {
                viewModel = LessonViewModel(context: context, chapter: chapter)
            }
        }
    }
}

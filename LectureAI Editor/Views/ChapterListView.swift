import SwiftUI
import SwiftData

struct ChapterListView: View {

    var course: Course

    @Environment(\.modelContext) private var context
    @State private var viewModel: ChapterViewModel?

    @State private var showAdd = false
    @State private var title = ""

    var body: some View {
        List {
            ForEach(viewModel?.chapters ?? []) { chapter in
                NavigationLink(destination: LessonListView(chapter: chapter)) {
                    Text(chapter.title)
                }
            }
            .onDelete { indexSet in
                viewModel?.deleteChapter(at: indexSet)
            }
            .onMove { from, to in
                viewModel?.move(from: from, to: to)
            }
        }
        .navigationTitle(course.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("+") {
                    showAdd = true
                }
            }
            ToolbarItem(placement: .navigationBarLeading) {
                EditButton()
            }
        }
        .onAppear {
            if viewModel == nil {
                viewModel = ChapterViewModel(context: context, course: course)
            }
        }
        .sheet(isPresented: $showAdd) {
            VStack {
                TextField("章節名稱", text: $title)
                    .textFieldStyle(.roundedBorder)

                Button("新增") {
                    viewModel?.addChapter(title: title)
                    title = ""
                    showAdd = false
                }
            }
            .padding()
        }
    }
}

import SwiftUI
import SwiftData

struct CourseListView: View {

    @Environment(\.modelContext) private var context
    @State private var viewModel: CourseViewModel?

    @State private var showAddSheet = false
    @State private var newCourseName = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel?.courses ?? []) { course in
                    NavigationLink(destination: ChapterListView(course: course)) {
                        Text(course.name)
                    }
                }
                .onDelete { indexSet in
                    viewModel?.deleteCourse(at: indexSet)
                }
            }
            .navigationTitle("課程")
            .toolbar {
                Button("+") {
                    showAddSheet = true
                }
            }
            .onAppear {
                if viewModel == nil {
                    viewModel = CourseViewModel(context: context)
                }
            }
            .sheet(isPresented: $showAddSheet) {
                VStack {
                    TextField("課程名稱", text: $newCourseName)
                        .textFieldStyle(.roundedBorder)
                        .padding()

                    Button("新增") {
                        viewModel?.addCourse(name: newCourseName)
                        newCourseName = ""
                        showAddSheet = false
                    }
                }
                .padding()
            }
        }
    }
}

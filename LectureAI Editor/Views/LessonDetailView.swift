import SwiftUI

struct LessonDetailView: View {
    @Bindable var lesson: Lesson

    var body: some View {
        List {
            Section("課堂資訊") {
                HStack {
                    Text("編號")
                    Spacer()
                    Text("\(lesson.lessonNumber)")
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("建立日期")
                    Spacer()
                    Text(lesson.createdAt, style: .date)
                        .foregroundStyle(.secondary)
                }
            }

            Section("影片") {
                if lesson.videoURL != nil {
                    Label("已附加影片", systemImage: "video.fill")
                        .foregroundStyle(Theme.primary)
                } else {
                    Label("尚未加入影片", systemImage: "video")
                        .foregroundStyle(.secondary)
                }
            }

            Section("字幕") {
                if lesson.subtitleText.isEmpty {
                    Text("尚未加入字幕")
                        .foregroundStyle(.secondary)
                } else {
                    Text(lesson.subtitleText)
                        .font(.body)
                }
            }

            Section("語音旁白") {
                if lesson.audioNarrationURL != nil {
                    Label("已附加音訊", systemImage: "waveform")
                        .foregroundStyle(Theme.primary)
                } else {
                    Label("尚未加入音訊", systemImage: "waveform")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(lesson.displayTitle)
    }
}

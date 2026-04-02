import Foundation
import SwiftData

@Model
final class Lesson {
    var id: UUID
    var lessonNumber: Int
    var title: String?
    var videoURL: URL?
    var subtitleText: String
    var audioNarrationURL: URL?
    var createdAt: Date

    var chapter: Chapter?

    init(
        lessonNumber: Int,
        title: String? = nil,
        videoURL: URL? = nil,
        subtitleText: String = "",
        audioNarrationURL: URL? = nil,
        createdAt: Date = Date()
    ) {
        self.id = UUID()
        self.lessonNumber = lessonNumber
        self.title = title
        self.videoURL = videoURL
        self.subtitleText = subtitleText
        self.audioNarrationURL = audioNarrationURL
        self.createdAt = createdAt
    }

    /// Display title, falls back to "Lesson X"
    var displayTitle: String {
        title ?? "Lesson \(lessonNumber)"
    }
}

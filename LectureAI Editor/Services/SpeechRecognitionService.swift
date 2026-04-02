import Foundation

/// Protocol defining speech-to-text capabilities.
protocol SpeechRecognitionServiceProtocol {
    func transcribe(audioAt url: URL, locale: String) async throws -> String
}

/// Concrete implementation — operations will be built out in Phase 4.
final class SpeechRecognitionService: SpeechRecognitionServiceProtocol {
    func transcribe(audioAt url: URL, locale: String) async throws -> String {
        fatalError("Not yet implemented — Phase 4")
    }
}

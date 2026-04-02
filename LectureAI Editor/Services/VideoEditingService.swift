import Foundation
import AVFoundation

/// Protocol defining video editing capabilities.
protocol VideoEditingServiceProtocol {
    func trimVideo(at url: URL, startTime: CMTime, endTime: CMTime) async throws -> URL
    func adjustSpeed(at url: URL, rate: Float) async throws -> URL
}

/// Concrete implementation — operations will be built out in Phase 3.
final class VideoEditingService: VideoEditingServiceProtocol {
    func trimVideo(at url: URL, startTime: CMTime, endTime: CMTime) async throws -> URL {
        fatalError("Not yet implemented — Phase 3")
    }

    func adjustSpeed(at url: URL, rate: Float) async throws -> URL {
        fatalError("Not yet implemented — Phase 3")
    }
}

import Foundation

/// Protocol defining audio processing capabilities.
protocol AudioProcessingServiceProtocol {
    func reduceNoise(at url: URL) async throws -> URL
    func normalizeVolume(at url: URL) async throws -> URL
}

/// Concrete implementation — operations will be built out in Phase 4.
final class AudioProcessingService: AudioProcessingServiceProtocol {
    func reduceNoise(at url: URL) async throws -> URL {
        fatalError("Not yet implemented — Phase 4")
    }

    func normalizeVolume(at url: URL) async throws -> URL {
        fatalError("Not yet implemented — Phase 4")
    }
}

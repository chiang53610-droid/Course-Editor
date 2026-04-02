import Foundation

/// Manages file storage in the app's Documents directory.
struct FileManagerHelper {

    static let shared = FileManagerHelper()

    private let fileManager = FileManager.default

    /// App Documents directory
    var documentsDirectory: URL {
        fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    /// Directory for storing course-related video files
    var videosDirectory: URL {
        let url = documentsDirectory.appendingPathComponent("Videos", isDirectory: true)
        ensureDirectoryExists(at: url)
        return url
    }

    /// Directory for storing audio narration files
    var audioDirectory: URL {
        let url = documentsDirectory.appendingPathComponent("Audio", isDirectory: true)
        ensureDirectoryExists(at: url)
        return url
    }

    /// Creates a unique file URL within the given directory
    func uniqueFileURL(in directory: URL, extension fileExtension: String) -> URL {
        let filename = UUID().uuidString + "." + fileExtension
        return directory.appendingPathComponent(filename)
    }

    /// Copies a file from source to destination, returning the destination URL
    func copyFile(from source: URL, to destinationDir: URL, extension fileExtension: String) throws -> URL {
        let destination = uniqueFileURL(in: destinationDir, extension: fileExtension)
        try fileManager.copyItem(at: source, to: destination)
        return destination
    }

    /// Deletes the file at the given URL if it exists
    func deleteFile(at url: URL) throws {
        if fileManager.fileExists(atPath: url.path) {
            try fileManager.removeItem(at: url)
        }
    }

    // MARK: - Private

    private func ensureDirectoryExists(at url: URL) {
        if !fileManager.fileExists(atPath: url.path) {
            try? fileManager.createDirectory(at: url, withIntermediateDirectories: true)
        }
    }
}

import UIKit

/// Saves photos picked for a night into the app's own folder, shrunk to at most 2,000 pixels on
/// the long side, about 400 KB each. They stay on the phone until uploads to Cloudflare R2 exist.
enum MediaStore {
    static let longestSide: CGFloat = 2000

    static var folder: URL {
        let url = URL.documentsDirectory.appending(path: "Media", directoryHint: .isDirectory)
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    /// Writes the photo and returns its file name, or nil when the data isn't an image.
    static func savePhoto(_ data: Data) throws -> String? {
        guard let image = UIImage(data: data) else { return nil }
        return try savePhoto(image)
    }

    static func savePhoto(_ image: UIImage) throws -> String? {
        let size = image.size
        let factor = min(1, longestSide / max(size.width, size.height))
        let target = CGSize(width: size.width * factor, height: size.height * factor)
        let resized = UIGraphicsImageRenderer(size: target).image { _ in image.draw(in: CGRect(origin: .zero, size: target)) }
        guard let jpeg = resized.jpegData(compressionQuality: 0.8) else { return nil }
        let name = UUID().uuidString + ".jpg"
        try jpeg.write(to: folder.appending(path: name))
        return name
    }

    static func delete(named name: String) {
        try? FileManager.default.removeItem(at: folder.appending(path: name))
    }

    static func image(named name: String) -> UIImage? {
        UIImage(contentsOfFile: folder.appending(path: name).path())
    }
}

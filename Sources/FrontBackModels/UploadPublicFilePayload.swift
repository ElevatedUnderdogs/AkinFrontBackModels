import Foundation

/// - Parameters:
///   - filename: The name to save it under in the public directory.
///   - contents: The file's bytes.
public struct UploadPublicFilePayload: Codable, Hashable, Sendable {
    public let filename: String
    public let contents: Data

    public init(filename: String, contents: Data) {
        self.filename = filename
        self.contents = contents
    }
}

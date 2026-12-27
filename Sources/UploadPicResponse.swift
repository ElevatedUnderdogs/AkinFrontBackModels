import Foundation

// Response model for the `uploadPic` API call
public struct UploadPicResponse: Codable {
    public var success: Bool
    public var imageUrl: String?

    public init(success: Bool, imageUrl: String? = nil) {
        self.success = success
        self.imageUrl = imageUrl
    }
}

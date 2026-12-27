import Foundation

// Response model for `addDisplay()` and `uploadPic` API calls
public struct AddDisplayPictureResponse: Codable {
    public var success: Bool
    public var imageUrl: String?

    public init(success: Bool, imageUrl: String? = nil) {
        self.success = success
        self.imageUrl = imageUrl
    }
}

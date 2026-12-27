import Foundation

/// The server starts the communication with cloudflare endpoints directly and gets a url
/// that is sent to the client to use.
public struct CloudflareImageURLS: Codable {

    /// The upload url that our server gets from pinging cloudflare.
    public let uploadURL: String

    /// The download url that our server configures using the cloudflare image id.
    /// It  won't work until you use the upload url to upload the image.
    public let downloadURL: String

    public init(uploadURL: String, downloadURL: String) {
        self.uploadURL = uploadURL
        self.downloadURL = downloadURL
    }
}

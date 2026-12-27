import Foundation

/// The ImageMetadata is provided from the client side before the cloudflare image id is available, that is why there
///  is also ImageInfo for when the cloudflareurl is available.
public struct ImageInfo: Codable, Hashable, Equatable {
    ///  When saving image metaData this will be the Upload url.
    ///  When provided in a greet process, this will be the Get url.
    public let imageStorageURL: String
    public let metaData: ImageMetadata

    public init(path: String, metaData: ImageMetadata) {
        self.imageStorageURL = path
        self.metaData = metaData
    }
}

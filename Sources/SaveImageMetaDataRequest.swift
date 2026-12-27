import Foundation
import StrongContractClient

public typealias SaveImageMetaDataRequest = Request<ImageMetadata, CloudflareImageURLS>
extension SaveImageMetaDataRequest {

    public static var saveImageMetaData: Self {
        .init(method: .post)
    }
}

import Foundation
import StrongContractClient

public typealias UploadImageRequest = Request<Empty, StandardPostResponse>
extension UploadImageRequest {

    public static var uploadProfileImage: Self {
        .init(method: .post, mimType: .octetStream)
    }

    public static var uploadImage: Self {
        .init(method: .post, mimType: .octetStream)
    }
}

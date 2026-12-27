import Foundation
import StrongContractClient

/// The body is the file's raw bytes.
public typealias UploadContactInfoRequest = Request<Data, StandardPostResponse>
extension UploadContactInfoRequest {
    public static var uploadContactInfo: Self { .init(method: .post) }
}

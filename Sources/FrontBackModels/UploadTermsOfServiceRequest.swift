import Foundation
import StrongContractClient

/// The body is the file's raw bytes.
public typealias UploadTermsOfServiceRequest = Request<Data, StandardPostResponse>
extension UploadTermsOfServiceRequest {
    public static var uploadTermsOfService: Self { .init(method: .post) }
}

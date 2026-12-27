import Foundation
import StrongContractClient

// MARK: - Public file uploads

public typealias UploadPublicFileRequest = Request<UploadPublicFilePayload, StandardPostResponse>
extension UploadPublicFileRequest {
    public static var uploadPublicFile: Self { .init(method: .post) }
}

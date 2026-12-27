import Foundation
import StrongContractClient

/// String should be the cloudflareurl at which the image can be accessed.
public typealias ModeratePicRequest = Request<String, StandardPostResponse>
extension ModeratePicRequest {

    public static var moderatePic: Self {
        .init(method: .post)
    }
}

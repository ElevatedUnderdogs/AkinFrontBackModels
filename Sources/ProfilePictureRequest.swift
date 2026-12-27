import Foundation
import StrongContractClient

public typealias ProfilePictureRequest = Request<Empty, Data?>
extension ProfilePictureRequest {

    public static var profileImage: Self {
        .init(method: .get, mimType: .octetStream)
    }
}

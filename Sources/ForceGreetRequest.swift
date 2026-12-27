import Foundation
import StrongContractClient

public typealias ForceGreetRequest = Request<ForceGreetPayload, StandardPostResponse>
extension ForceGreetRequest {

    public static var forceGreet: Self {
        .init(method: .post)
    }
}

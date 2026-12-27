import Foundation
import StrongContractClient

public typealias AdoptContextRequest = Request<ContextIdPayload, StandardPostResponse>
extension AdoptContextRequest {
    public static var adoptContext: Self { .init(method: .post) }
}

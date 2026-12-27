import Foundation
import StrongContractClient

public typealias SetAlgorithmRequest = Request<SetAlgorithmPayload, StandardPostResponse>
extension SetAlgorithmRequest {
    public static var setAlgorithm: Self { .init(method: .post) }
}

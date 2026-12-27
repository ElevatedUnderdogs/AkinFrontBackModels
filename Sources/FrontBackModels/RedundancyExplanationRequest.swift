import Foundation
import StrongContractClient

public typealias RedundancyExplanationRequest = Request<Empty, RedundancyExplanationResponse>
extension RedundancyExplanationRequest {
    public static var redundancyExplanation: Self { .init(method: .get) }
}

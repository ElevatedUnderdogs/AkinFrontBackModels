import Foundation
import StrongContractClient

public typealias ExclusionCostRequest = Request<Empty, ExclusionCostResponse>
extension ExclusionCostRequest {
    public static var exclusionCost: Self { .init(method: .get) }
}

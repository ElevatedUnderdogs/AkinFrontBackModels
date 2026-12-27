import Foundation
import StrongContractClient

// MARK: - Requirements, venues, algorithm

public typealias SetRequirementRequest = Request<SetRequirementPayload, ExclusionCostResponse>
extension SetRequirementRequest {
    public static var setRequirement: Self { .init(method: .post) }
}

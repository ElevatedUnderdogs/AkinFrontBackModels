import Foundation
import StrongContractClient

public typealias UpdateUserRelationPreferenceRequest = Request<RelationUpdatePayload, StandardPostResponse>
extension UpdateUserRelationPreferenceRequest {
    /// Blocks a user from being considered for meetups with this user.
    public static var updateUserRelation: Self {
        .init(method: .patch)
    }
}

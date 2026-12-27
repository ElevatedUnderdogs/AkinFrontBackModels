import Foundation
import StrongContractClient

// MARK: - The member profile, build 27

/// The endpoint a member profile calls: a member's id in, their ``MemberProfileSummary`` out.
public typealias MemberProfileSummaryRequest = Request<UUID, MemberProfileSummary>

extension MemberProfileSummaryRequest {

    /// What the profile shows about a member that a chip does not carry. The payload is the
    /// subject's id; the viewer comes from the token.
    public static var memberProfileSummary: Self {
        .init(method: .post)
    }
}

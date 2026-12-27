import Foundation

// MARK: - Motivation experiment

/// The two arms of the intrinsic versus extrinsic experiment.
///
/// Assignment is a pure function of the user id, so it is stable across sessions and
/// across devices without storing anything, and both arms are reachable.
public enum VenueMotivationArm: String, Codable, Equatable, Sendable, CaseIterable {

    /// The ask is framed as helping future matches happen at good venues. No reward.
    case intrinsic

    /// The ask carries a concrete in-app benefit.
    case extrinsic

    /// Stable assignment from a user identifier.
    ///
    /// Uses the low bit of a sum over the uuid's bytes rather than `hashValue`,
    /// because Swift's string and uuid hashing is seeded per process and would put
    /// the same user in a different arm on every server restart.
    public static func forUser(_ userIdentifier: UUID) -> VenueMotivationArm {
        var total: UInt32 = 0
        withUnsafeBytes(of: userIdentifier.uuid) { buffer in
            total = buffer.reduce(into: (0 as UInt32)) { running, byte in
                // `+` rather than `&+`: a uuid is 16 bytes, so this sum is at most 16 times 255,
                // which is 4,080 and cannot overflow a UInt32. Masking here would hide an
                // overflow that cannot happen, and trapping is what should happen if the input
                // ever stops being 16 bytes.
                running += UInt32(byte)
            }
        }
        return total % 2 == 0 ? .intrinsic : .extrinsic
    }
}

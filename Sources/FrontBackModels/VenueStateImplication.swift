import Foundation

/// What one standing row implies about the venue's awareness: the state it implies,
/// when, and whether that word is the venue's own.
struct VenueStateImplication {
    let state: VenueAwarenessState
    let instant: Date
    let isVenuesOwnWord: Bool
}

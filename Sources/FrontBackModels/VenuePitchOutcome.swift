import Foundation

/// The name this type used to carry.
///
/// Renamed by `VENUE_ASK_REWRITE_GOAL_LOOP.md` item 3.2, which requires that no
/// production symbol in the venue introduction feature calls the errand a pitch.
/// The decisions table of both loops says the same thing in prose: the reader asks
/// whether somebody is familiar with the program, and never walks up to pitch.
///
/// The alias is kept so the server, which stores these on a `VenuePitch` row and
/// in a `venue_pitches` table, keeps compiling without a schema change. The raw
/// values are untouched by the rename, so nothing persisted moves.
public typealias VenuePitchOutcome = VenueAskOutcome

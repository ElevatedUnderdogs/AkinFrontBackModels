import Foundation
/// Whether a profile answer describes the member or the partner they are looking for.
///
/// Mirrors `Question.Response.Selections.MyTheir`, because a profile answer has to be able to sit
/// exactly where a member's own answer sits. Compatibility is computed by comparing what one member
/// wants (`their`) against what the other IS (`my`), so a profile that could not say which of the
/// two it meant would be unusable by the matcher no matter how well it was stored.
public enum ProfileSelectionSide: String, Codable, CaseIterable, Hashable, Sendable {
    /// Describes the member.
    case my  // swiftlint:disable:this identifier_name
    /// Describes the partner the member is looking for.
    case their
}

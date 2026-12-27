import Foundation

public enum ChooseForMeOutcome: String, Codable, CaseIterable, Hashable, Sendable {

    /// A candidate was chosen. `chosen` carries them.
    case chose

    /// Nobody is nearby at all.
    case noCandidates

    /// People are nearby, but not one of them is greetable at this moment.
    case allUnavailable
}

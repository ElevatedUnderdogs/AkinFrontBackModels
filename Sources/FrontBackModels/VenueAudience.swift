import Foundation

/// Which video a venue asked for.
public enum VenueAudience: String, Codable, Sendable, Equatable, CaseIterable {

    /// Counter staff: the short muted cut, read with a line behind the customer.
    case counterStaff

    /// The owner or manager: cost, effort, return, in that order.
    case ownerOrManager

    /// The film this audience is shown, named as the asset is named.
    public var videoIdentifier: String {
        switch self {
        case .counterStaff: return "A_counter"
        case .ownerOrManager: return "B_owner"
        }
    }

    /// The audience as it appears in a heading.
    public var title: String {
        switch self {
        case .counterStaff: return "I work here"
        case .ownerOrManager: return "I own or manage here"
        }
    }

    /// What to call this audience inside a sentence.
    ///
    /// ``title`` is the label on a button the venue picks, written in their voice,
    /// so lowercasing it mid-sentence produced "Playing the i work here version."
    /// with a bare lowercase i. A sentence needs a noun, not a button.
    public var described: String {
        switch self {
        case .counterStaff: return "counter staff"
        case .ownerOrManager: return "owner and manager"
        }
    }
}

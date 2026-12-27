import Foundation

/// Codes currently assigned to one venue.
public struct PhysicalQRVenueCodesResponse: Codable, Sendable, Equatable, Hashable {
    public let codes: [PhysicalQRVenueCodeRow]

    public init(codes: [PhysicalQRVenueCodeRow]) {
        self.codes = codes
    }
}

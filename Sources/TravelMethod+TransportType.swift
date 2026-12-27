#if canImport(MapKit)
import MapKit

extension TravelMethod {

    public var transportType: MKDirectionsTransportType {
        switch self {
        case .bike: return .walking
        case .car, .motorcycle: return .automobile
        case .none: return .walking
        case .walk: return .walking
        case .transit: return .transit
        }
    }
}
#endif

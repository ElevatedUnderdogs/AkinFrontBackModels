import Foundation
import StrongContractClient

/// String is search query.
public typealias SearchSavedVenues = Request<String, [ImpactVenue]>
extension SearchSavedVenues {

    public static var searchSavedVenues: Self {
        .init(method: .post)
    }
}


public typealias UpdateUserLocationRequest = Request<LocationPayload, StandardPostResponse>
extension UpdateUserLocationRequest {
    /// Sends an updated user location.
    public static var updateUserLocation: Self {
        .init(method: .put)
    }
}

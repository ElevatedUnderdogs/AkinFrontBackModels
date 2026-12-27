import Foundation
import StrongContractClient

// MARK: - Venue logo image

/// `GET /venueLogoImage/<id>` answers with the stored logo image, with its own content type.
/// The address comes back from `venueLogo` in `VenueLogoResponse.logoUrl`; the client reads
/// the `id` off its last path
/// component and asks for it with `venueLogoImage(id:)`.
///
/// Exception to the POST-body rule: this stays a GET URL, the one `VenueLogoResponse.logoUrl`
/// returns, so the server can later serve images from another host or CDN (S3, R2) without a
/// client update or proxying the bytes, and standard HTTP caching keeps working.
public typealias VenueLogoImageRequest = Request<Empty, Data>
extension VenueLogoImageRequest {

    /// The folder the images are served from. The server adds `/:imageID` to this path.
    public static var venueLogoImage: Self {
        .init(method: .get, mimType: .octetStream, assertHasAccessToken: false)
    }

    /// The request for one stored image: the folder path, then its id.
    public static func venueLogoImage(id: String) -> Self {
        .init(path: "\(venueLogoImage.path)/\(id)", method: .get, mimType: .octetStream, assertHasAccessToken: false)
    }

    /// The name of the path parameter that carries the image id: the server reads
    /// `req.parameters.get(VenueLogoImageRequest.imageIDParameter)`.
    public static let imageIDParameter = "imageID"

    /// The route the server registers: the folder path, then the `:imageID` parameter. The client never sends
    /// this path; it sends `venueLogoImage(id:)`, which fills the parameter in.
    public static var venueLogoImageRoute: Self {
        .init(
            path: "\(venueLogoImage.path)/:\(imageIDParameter)",
            method: .get,
            mimType: .octetStream,
            assertHasAccessToken: false
        )
    }
}

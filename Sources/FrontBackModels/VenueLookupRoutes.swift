//
//  VenueLookupRoutes.swift
//  AkinFrontBackModels
//
//  The server asks Google Places for the app so the key never leaves the server.
//  The responses are the subset of Google's fields the server's field masks request.
//

import Foundation
import StrongContractClient

// MARK: - Details

/// - Parameter placeId: Google's place identifier, without the `places/` prefix.
public struct VenueDetailsPayload: Codable, Hashable, Sendable {
    public let placeId: String

    public init(placeId: String) {
        self.placeId = placeId
    }
}

/// One place, as Google's Place Details returns it.
public struct VenueDetailsResponse: Codable, Hashable, Sendable {

    /// Google's `LocalizedText`.
    public struct DisplayName: Codable, Hashable, Sendable {
        public let text: String?

        public init(text: String?) {
            self.text = text
        }
    }

    /// One photo. `name` is shaped `places/<id>/photos/<id>`.
    public struct Photo: Codable, Hashable, Sendable {
        public let name: String

        public init(name: String) {
            self.name = name
        }
    }

    public struct Location: Codable, Hashable, Sendable {
        public let latitude: Double
        public let longitude: Double

        public init(latitude: Double, longitude: Double) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }

    public let id: String?
    public let displayName: DisplayName?
    public let formattedAddress: String?
    public let location: Location?
    public let googleMapsUri: String?
    public let types: [String]?
    public let photos: [Photo]?

    public init(
        id: String?,
        displayName: DisplayName?,
        formattedAddress: String?,
        location: Location?,
        googleMapsUri: String?,
        types: [String]?,
        photos: [Photo]?
    ) {
        self.id = id
        self.displayName = displayName
        self.formattedAddress = formattedAddress
        self.location = location
        self.googleMapsUri = googleMapsUri
        self.types = types
        self.photos = photos
    }
}

/// POST because the place identifier travels in the body.
public typealias VenueDetailsRequest = Request<VenueDetailsPayload, VenueDetailsResponse>
extension VenueDetailsRequest {
    public static var venueDetails: Self { .init(method: .post, assertHasAccessToken: false) }
}

// MARK: - Autocomplete

/// - Parameters:
///   - input: What the member typed.
///   - sessionToken: Google bills an autocomplete session as one unit only when this travels
///     with every request of the session.
///   - locationBias: Google's `locationBias`, for example a `rectangle` with `low` and `high`.
///   - includedPrimaryTypes: Google place types to restrict the suggestions to.
public struct VenueAutocompletePayload: Codable, Hashable, Sendable {
    public let input: String
    public let sessionToken: String?
    public let locationBias: [String: [String: [String: Double]]]?
    public let includedPrimaryTypes: [String]?

    public init(
        input: String,
        sessionToken: String? = nil,
        locationBias: [String: [String: [String: Double]]]? = nil,
        includedPrimaryTypes: [String]? = nil
    ) {
        self.input = input
        self.sessionToken = sessionToken
        self.locationBias = locationBias
        self.includedPrimaryTypes = includedPrimaryTypes
    }
}

/// Google's autocomplete answer. Google leaves `suggestions` out when there are none.
public struct VenueAutocompleteResponse: Codable, Hashable, Sendable {

    public struct TextBlock: Codable, Hashable, Sendable {
        public let text: String

        public init(text: String) {
            self.text = text
        }
    }

    public struct StructuredFormat: Codable, Hashable, Sendable {
        public let mainText: TextBlock
        public let secondaryText: TextBlock?

        public init(mainText: TextBlock, secondaryText: TextBlock?) {
            self.mainText = mainText
            self.secondaryText = secondaryText
        }
    }

    public struct PlacePrediction: Codable, Hashable, Sendable {
        public let placeId: String
        public let structuredFormat: StructuredFormat

        public init(placeId: String, structuredFormat: StructuredFormat) {
            self.placeId = placeId
            self.structuredFormat = structuredFormat
        }
    }

    public struct Suggestion: Codable, Hashable, Sendable {
        public let placePrediction: PlacePrediction?

        public init(placePrediction: PlacePrediction?) {
            self.placePrediction = placePrediction
        }
    }

    public let suggestions: [Suggestion]?

    public init(suggestions: [Suggestion]?) {
        self.suggestions = suggestions
    }
}

public typealias VenueAutocompleteRequest = Request<VenueAutocompletePayload, VenueAutocompleteResponse>
extension VenueAutocompleteRequest {
    public static var venueAutocomplete: Self { .init(method: .post, assertHasAccessToken: false) }
}

// MARK: - Photo address

/// - Parameters:
///   - placeId: Google's place identifier, without the `places/` prefix.
///   - photoId: The last part of a photo `name` (`places/<placeId>/photos/<photoId>`).
///   - maxWidthPx: The width to ask Google for; the server clamps it, and nil uses its default.
public struct VenuePhotoAddressPayload: Codable, Hashable, Sendable {
    public let placeId: String
    public let photoId: String
    public let maxWidthPx: Int?

    public init(placeId: String, photoId: String, maxWidthPx: Int? = nil) {
        self.placeId = placeId
        self.photoId = photoId
        self.maxWidthPx = maxWidthPx
    }
}

/// - Parameter photoUri: Google's short-lived image address; it carries no API key.
public struct VenuePhotoAddressResponse: Codable, Hashable, Sendable {
    public let photoUri: String

    public init(photoUri: String) {
        self.photoUri = photoUri
    }
}

/// The server asks Google for the image address so the key stays on the server.
public typealias VenuePhotoAddressRequest = Request<VenuePhotoAddressPayload, VenuePhotoAddressResponse>
extension VenuePhotoAddressRequest {
    public static var venuePhotoAddress: Self { .init(method: .post, assertHasAccessToken: false) }
}

// MARK: - Venue logo

/// Asks for a venue's logo. Send the Google place identifier when the code carries one; otherwise send
/// the venue name with a latitude and longitude so the server can find the place itself.
/// - Parameters:
///   - placeId: Google's place identifier, without the `places/` prefix.
///   - name: The venue name, used only when there is no place identifier.
///   - latitude: Where the venue is, used only with the name.
///   - longitude: Where the venue is, used only with the name.
public struct VenueLogoPayload: Codable, Hashable, Sendable {
    public let placeId: String?
    public let name: String?
    public let latitude: Double?
    public let longitude: Double?

    public init(
        placeId: String? = nil,
        name: String? = nil,
        latitude: Double? = nil,
        longitude: Double? = nil
    ) {
        self.placeId = placeId
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
    }
}

/// Where a venue logo address came from.
public enum VenueLogoSource: String, Codable, Hashable, Sendable {
    /// The icon the venue publishes on its own website.
    case website
    /// A photo of the venue from Google, used when the website has no usable icon.
    case photo
    /// Nothing was found, so `logoUrl` is nil and the client shows the venue initials.
    case none
}

/// - Parameters:
///   - logoUrl: An https address for the image, or nil when none was found.
///   - source: Where `logoUrl` came from.
///
/// Exception to the POST-body rule: `logoUrl` stays a direct GET address for the image. A URL lets
/// the server move images to another host or CDN (S3, R2) without a client update or proxying the
/// bytes, and it keeps standard HTTP caching.
public struct VenueLogoResponse: Codable, Hashable, Sendable {
    public let logoUrl: String?
    public let source: VenueLogoSource

    public init(logoUrl: String?, source: VenueLogoSource) {
        self.logoUrl = logoUrl
        self.source = source
    }
}

/// The server finds the logo so no Google key and no website scraping live in a client.
public typealias VenueLogoRequest = Request<VenueLogoPayload, VenueLogoResponse>
extension VenueLogoRequest {
    public static var venueLogo: Self { .init(method: .post, assertHasAccessToken: false) }
}

// MARK: - Venue Wallet pass

/// What the App Clip's "Add to Apple Wallet" button sends to get a signed pass for one venue's code.
/// - Parameters:
///   - venueName: The venue's name, printed on the pass.
///   - referralURL: The code's https join link, which the pass's QR code opens.
///   - holderName: The staff member's name, when they gave one.
public struct VenueWalletPassPayload: Codable, Hashable, Sendable {
    public let venueName: String
    public let referralURL: String
    public let holderName: String?

    public init(venueName: String, referralURL: String, holderName: String? = nil) {
        self.venueName = venueName
        self.referralURL = referralURL
        self.holderName = holderName
    }
}

/// `POST /api/venues/walletPass` answers with the signed `.pkpass` bytes, not JSON.
public typealias VenueWalletPassRequest = Request<VenueWalletPassPayload, Data>
extension VenueWalletPassRequest {
    public static var venueWalletPass: Self {
        .init(path: "api/venues/walletPass", method: .post, mimType: .octetStream, assertHasAccessToken: false)
    }
}

// MARK: - Venue logo image

/// `GET /venueLogoImage/<id>` answers with the stored logo image, with its own content type. The address
/// comes back from `venueLogo` in `VenueLogoResponse.logoUrl`; the client reads the `id` off its last path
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

// MARK: - Venue website badges

/// The two badge styles a venue pastes into its website.
public enum VenueBadgeStyle: String, Codable, CaseIterable, Hashable, Sendable {
    case light
    case dark

    /// The name of the SVG file the server holds for this style.
    public var fileName: String { "badge-\(rawValue).svg" }

    /// The folder the server serves the badges from, as a path component.
    public static var folder: String { "venueBadges" }
}

/// `GET /venueBadges/badge-light.svg` and `badge-dark.svg`: the image a venue's website embeds.
/// The server serves them as static files, so these contracts name the paths both sides agree on.
///
/// Exception to the POST-body rule: third-party venue websites embed these in HTML
/// `<img src="...">` tags, and browsers fetch `<img>` sources only with GET, from Vapor's
/// `Public/venueBadges/` static directory.
public typealias VenueBadgeRequest = Request<Empty, Data>
extension VenueBadgeRequest {

    public static var venueBadgeLight: Self {
        .init(
            path: "\(VenueBadgeStyle.folder)/\(VenueBadgeStyle.light.fileName)",
            method: .get, contentType: "image/svg+xml", assertHasAccessToken: false
        )
    }

    public static var venueBadgeDark: Self {
        .init(
            path: "\(VenueBadgeStyle.folder)/\(VenueBadgeStyle.dark.fileName)",
            method: .get, contentType: "image/svg+xml", assertHasAccessToken: false
        )
    }

    /// The contract for one style.
    public static func venueBadge(style: VenueBadgeStyle) -> Self {
        switch style {
        case .light: return venueBadgeLight
        case .dark: return venueBadgeDark
        }
    }
}

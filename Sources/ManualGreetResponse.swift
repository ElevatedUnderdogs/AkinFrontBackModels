import Foundation

public enum ManualGreetResponse: Codable {

    case notification(ManualGreetNotification)
    case otherUserIsInGreet
    case thisUserIsInGreet
    case thisAndOtherUserAlreadyInSameGreet
    case noNearbyVenuesOpen
}

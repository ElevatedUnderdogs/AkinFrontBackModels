import Foundation

extension GreetAction {
    /// Why do we need explicit coding keys when they match what would be synthesized?
    /// In order to give them CaseIterable conformance for schema generators to list every case.
    /// Schema generator: https://github.com/ElevatedUnderdogs/DecodableSchema
    enum CodingKeys: String, CodingKey, CaseIterable {
        case manualGreetInitiated, agreedToMeet, rejectTime, travelTimeToVenue,
            travelDistanceToVenue, dismissGreet, closeApp, tappedRedVoipReject, notGettingCloser,
            callInitiated, callAnswered, callDeclined, callEnded, viewedGreetScreen, confirmedMet,
            rated
    }
}

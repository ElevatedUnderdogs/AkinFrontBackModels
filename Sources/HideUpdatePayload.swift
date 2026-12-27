import Foundation

public struct HideUpdatePayload: Codable, Hashable, Equatable {
    public let hideMe: Bool
    public let hideOption: HideOption

    public init(hideMe: Bool, hideOption: HideOption) {
        self.hideMe = hideMe
        self.hideOption = hideOption
    }
}

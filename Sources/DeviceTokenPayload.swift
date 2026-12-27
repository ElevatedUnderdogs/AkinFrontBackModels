import Foundation

public struct DeviceTokenPayload: Codable, Hashable, Equatable {
    public let deviceToken: String
    public let platform: String
    public let deviceId: UUID?
    public let buildSource: BuildSource

    public init(
        deviceToken: String,
        platform: String? = nil,
        deviceId: UUID?,
        buildSource: BuildSource
    ) {
        self.deviceToken = deviceToken
        self.platform = platform ?? getPlatform
        self.deviceId = deviceId
        self.buildSource = buildSource
    }
}

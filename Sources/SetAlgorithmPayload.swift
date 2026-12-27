import Foundation

public struct SetAlgorithmPayload: Codable {
    public let algorithm: String

    public init(algorithm: String) {
        self.algorithm = algorithm
    }
}

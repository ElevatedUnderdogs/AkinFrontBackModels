import Foundation


/// One aggregate answer. It cannot be constructed below the k-anonymity floor: the failable init
/// returns nil, so a too-small cohort can never be packaged into a sellable answer.
public struct MarketAnswer: Codable, Hashable {
    public let value: Double
    public let cohortSize: Int
    public let noiseScale: Double

    public init?(value: Double, cohortSize: Int, noiseScale: Double) {
        guard cohortSize >= KAnonymityFloor else { return nil }
        self.value = value
        self.cohortSize = cohortSize
        self.noiseScale = noiseScale
    }
}

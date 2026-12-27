import Foundation

public struct UpdateFlagTreatment: Codable {
    public let treatment: ModerationTreatment
    public let flag: ReportFlag

    public init(treatment: ModerationTreatment, flag: ReportFlag) {
        self.treatment = treatment
        self.flag = flag
    }
}

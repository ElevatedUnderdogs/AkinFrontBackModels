
public typealias GetFlagTreatmentRequest = Request<Empty, [ReportFlag: ModerationTreatment]>

extension GetFlagTreatmentRequest {

    public static var getFlagTreatmentSettings: Self {
        .init(method: .get)
    }
}

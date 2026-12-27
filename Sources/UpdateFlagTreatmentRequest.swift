import Foundation
import StrongContractClient

public typealias UpdateFlagTreatmentRequest = Request<UpdateFlagTreatment, StandardPostResponse>

extension UpdateFlagTreatmentRequest {

    public static var updateFlagTreatment: Self {
        .init(method: .put)
    }
}

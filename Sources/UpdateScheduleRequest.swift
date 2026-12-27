import Foundation
import StrongContractClient

public typealias UpdateScheduleRequest = Request<[Week.Day], StandardPostResponse>
extension UpdateScheduleRequest {
    /// This is used to update when people are available to meet up with others.
    public static var updateSchedule: Self {
        .init(method: .put)
    }
}

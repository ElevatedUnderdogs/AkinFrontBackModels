import Foundation
import StrongContractClient

public typealias GreetEventRequest = Request<GreetEventPayload, StandardPostResponse>
extension GreetEventRequest {

    public static var logGreetEvent: Self {
        .init(method: .put)
    }
}

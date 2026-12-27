import Foundation
import StrongContractClient

public typealias SendGreetEvent = Request<GreetActionPayload, GreetEvent>
extension SendGreetEvent {

    public static var sendGreetEvent: Self {
        .init(method: .post)
    }
}

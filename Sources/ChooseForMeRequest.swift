import Foundation
import StrongContractClient

public typealias ChooseForMeRequest = Request<ChooseForMePayload, ChooseForMeResponse>

extension ChooseForMeRequest {

    /// Picks the best greetable member near the caller and reports who, and
    /// why. Choosing does NOT start the greet: the client opens the greet flow
    /// itself once the user has seen and accepted the choice.
    public static var chooseForMe: Self {
        .init(method: .post)
    }
}

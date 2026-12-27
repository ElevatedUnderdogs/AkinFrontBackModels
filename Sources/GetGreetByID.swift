import Foundation
import StrongContractClient

public typealias GetGreetByID = Request<UUID, Greet>
extension GetGreetByID {

    public static var getGreetByID: Self {
        .init(method: .post)
    }
}

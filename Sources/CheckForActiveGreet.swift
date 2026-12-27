import Foundation
import StrongContractClient

public typealias CheckForActiveGreet = Request<Empty, Greet.Notification?>

extension CheckForActiveGreet {

    public static var checkForActiveGreet: Self {
        .init(method: .get)
    }
}

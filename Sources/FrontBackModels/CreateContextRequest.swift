import Foundation
import StrongContractClient

// MARK: - Contexts

public typealias CreateContextRequest = Request<CreateContextPayload, StandardPostResponse>
extension CreateContextRequest {
    public static var createContext: Self { .init(method: .post) }
}

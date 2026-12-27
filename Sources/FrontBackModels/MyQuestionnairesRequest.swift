import Foundation
import StrongContractClient

public typealias MyQuestionnairesRequest = Request<Empty, [MyQuestionnaire]>
extension MyQuestionnairesRequest {
    public static var myQuestionnaires: Self { .init(method: .get) }
}

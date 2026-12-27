import Foundation

public struct SetRequirementPayload: Codable {
    public let contextId: UUID
    public let questionId: UUID
    public let flavor: RequirementFlavor
    public let responseIds: [UUID]

    public init(contextId: UUID, questionId: UUID, flavor: RequirementFlavor, responseIds: [UUID]) {
        self.contextId = contextId
        self.questionId = questionId
        self.flavor = flavor
        self.responseIds = responseIds
    }
}

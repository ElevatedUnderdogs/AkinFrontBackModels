import Foundation

public enum RequirementFlavor: String, Codable, CaseIterable {
    case mustHaveAnswered = "must_have_answered"
    case mustNotHaveChosen = "must_not_have_chosen"
    case mustHaveChosenOneOf = "must_have_chosen_one_of"
}

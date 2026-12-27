import Foundation

public enum ModerationContentType: String, Codable, CaseIterable {
    case question
    case response
    case imageMetaData
}

import Foundation

extension PrefetchUserForResponse {
    public struct UserDetail: Codable {
        public var id: UUID
        public var name: String
        public var profileImageUrl: String?
    }
}

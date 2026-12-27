import Foundation

extension AuthorVisibility {
    public enum Legacy {

        /// Nothing was said about authorship, and the author could not be subscribed to from
        /// the content. That is what ``AuthorVisibility/anonymized`` means.
        public static let silent = "silent"

        /// The surface claimed a member wrote it, without saying which member. After R21.12 it
        /// disclosed the author to nobody, including subscribers, so it and ``silent`` had become
        /// the same thing behind two labels.
        public static let unattributedAnnounced = "unattributedAnnounced"

        /// Every raw value this type has ever written, current cases included.
        ///
        /// The database CHECK constraint has to admit all of these until the GOAL_LOOP14 backfill
        /// has run and been proven revertible, because a constraint narrower than the data is a
        /// failed write, not a clean migration.
        public static let allStoredRawValues: [String] = [
            AuthorVisibility.attributed.rawValue,
            AuthorVisibility.anonymized.rawValue,
            silent,
            unattributedAnnounced
        ]

        /// The documented mapping from any stored value to a current case.
        ///
        /// - Parameter rawValue: whatever the storage holds.
        /// - Returns: the case that value means today.
        public static func visibility(forStored rawValue: String) -> AuthorVisibility {
            if let known = AuthorVisibility(knownRawValue: rawValue) {
                return known
            }
            // An unrecognised value is one this build does not understand. The two possible
            // guesses are not symmetric: guessing `attributed` publishes a name the value might
            // have been withholding, which the member cannot take back from anyone who saw it.
            // Guessing `anonymized` withholds a name it might have published, which is visible,
            // reportable and fixable. Fail closed.
            return .anonymized
        }
    }
}

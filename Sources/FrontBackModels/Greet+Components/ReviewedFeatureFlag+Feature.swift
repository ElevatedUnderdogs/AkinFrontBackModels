extension ReviewedFeatureFlag {
    // MARK: - Feature identity

    /// One case per flag, including the master switch.
    ///
    /// The master switch is a case rather than an exception to the set, because the debug view
    /// lists switches and a master switch the view has to special case is a master switch that
    /// gets forgotten when a ninth flag is added.
    public enum Feature: String, CaseIterable, Sendable {

        /// ``isReviewedFeaturesEnabled``.
        case master  // swiftlint:disable:this inclusive_language

        /// ``isUnboundedContextsEnabled``.
        case unboundedContexts

        /// ``isMemberCreatedContextsEnabled``.
        case memberCreatedContexts

        /// ``isPerContextParticipationEnabled``.
        case perContextParticipation

        /// ``isSubscribedMembersEnabled``.
        case subscribedMembers

        /// ``isSubscribedQuestionnairesEnabled``.
        case subscribedQuestionnaires

        /// ``isQuestionnairePreferencesEnabled``.
        case questionnairePreferences

        /// ``isWantToMeetEnabled``.
        case wantToMeet

        /// ``isQuestionnaireMatchmakingEnabled``.
        case questionnaireMatchmaking

        /// ``isBuiltInRomanceContextEnabled``.
        case builtInRomanceContext

        /// The STORED KEY this flag is recorded under, which is also its identity on the wire.
        ///
        /// IT IS NOT THE DECLARATION'S SPELLING ANY MORE, for two of the nine, and that is
        /// deliberate. GOAL_LOOP37 renamed follow to subscribe throughout, so the two
        /// declarations above are now `isSubscribedMembersEnabled` and
        /// `isSubscribedQuestionnairesEnabled`. These strings did not move with them: the
        /// server's `reviewed_flag_settings` rows, every per member override, and
        /// ``ResolvedFlag/flag`` are keyed on them, and a key that changes is a flag whose
        /// stored value stops being found. GOAL_LOOP34 item 0.F1 already shipped the GL29
        /// features OFF in production by writing one fact in two places, and this is the same
        /// hazard from the other direction.
        ///
        /// ``declaredPropertyName`` is what the source says today. This is what the field
        /// says. `GL34ShippingDefaultTests` reads the first and
        /// `ReviewedFeatureFlagStoredKeyTests` pins the second.
        public var propertyName: String {
            switch self {
            case .master: return "isReviewedFeaturesEnabled"
            case .unboundedContexts: return "isUnboundedContextsEnabled"
            case .memberCreatedContexts: return "isMemberCreatedContextsEnabled"
            case .perContextParticipation: return "isPerContextParticipationEnabled"
            case .subscribedMembers: return "isFollowingMembersEnabled"
            case .subscribedQuestionnaires: return "isFollowingQuestionnairesEnabled"
            case .questionnairePreferences: return "isQuestionnairePreferencesEnabled"
            case .wantToMeet: return "isWantToMeetEnabled"
            case .questionnaireMatchmaking: return "isQuestionnaireMatchmakingEnabled"
            case .builtInRomanceContext: return "isBuiltInRomanceContextEnabled"
            }
        }

        /// The spelling of the `static var` this case switches, as the source declares it today.
        ///
        /// Separate from ``propertyName`` since GOAL_LOOP37, because the two stopped being one
        /// string: the declarations were renamed to subscribe and the stored keys were not. This
        /// is the one `GL34ShippingDefaultTests` looks up, because that test reads this file's
        /// declarations and compares each literal against ``shippingDefault(for:)``.
        public var declaredPropertyName: String {
            switch self {
            case .subscribedMembers: return "isSubscribedMembersEnabled"
            case .subscribedQuestionnaires: return "isSubscribedQuestionnairesEnabled"
            case .master, .unboundedContexts, .memberCreatedContexts, .perContextParticipation,
                 .questionnairePreferences, .questionnaireMatchmaking, .wantToMeet,
                 .builtInRomanceContext:
                return propertyName
            }
        }

        /// A short label for the switch, in the member's words rather than the code's.
        public var title: String {
            switch self {
            case .master: return "All reviewed features"
            case .unboundedContexts: return "More than two contexts"
            case .memberCreatedContexts: return "Members can make contexts"
            case .perContextParticipation: return "Context on and off switch"
            case .subscribedMembers: return "Subscribe to a member"
            case .subscribedQuestionnaires: return "Subscribe to a questionnaire"
            case .questionnairePreferences: return "Questionnaire on and off switch"
            case .wantToMeet: return "Want to meet"
            case .questionnaireMatchmaking: return "Enable meetups based on questionnaires"
            case .builtInRomanceContext: return "Built in romance context"
            }
        }

        /// What turning the switch on actually does, said the way it would be said to a member.
        ///
        /// A debug row that reads "isWantToMeetEnabled" tells the operator the name of a variable
        /// and nothing about what flipping it will do to the screen in front of them.
        public var memberDescription: String {
            switch self {
            case .master:
                return "The switch above all the others. With it off, none of the features below "
                    + "appear and none of them talk to the server."
            case .unboundedContexts:
                return "Answer a question in any of your contexts, not just two. The selector "
                    + "above a question scrolls, and the count opens a search."
            case .memberCreatedContexts:
                return "Add a context in your own words. Everyone can then find it and join it."
            case .perContextParticipation:
                return "Switch a context off and you leave it: nobody finds you there and its "
                    + "questionnaires leave your feed."
            case .subscribedMembers:
                return "Subscribe to a member and you hear about the questions they write."
            case .subscribedQuestionnaires:
                return "Subscribe to a questionnaire and you hear when it gains a question."
            case .questionnairePreferences:
                return "Switch a questionnaire off in a context and your answers to it stop "
                    + "counting there. Switch it back on and they count again."
            case .wantToMeet:
                return "Mark somebody you would like to meet. Nobody is told, at any point. It "
                    + "only moves them up your nearby list."
            case .questionnaireMatchmaking:
                return "Let answers inside a questionnaire count towards who we introduce you "
                    + "to. Off until the design is settled."
            case .builtInRomanceContext:
                return "Romance is one of the contexts the app ships with. Switch it off and it "
                    + "disappears from every selector, list and feed. Nothing you wrote in it is "
                    + "deleted."
            }
        }

        /// The feature area the flag belongs to, for grouping the debug rows.
        public var area: String {
            switch self {
            case .master: return "Master"
            case .unboundedContexts, .memberCreatedContexts, .perContextParticipation,
                 .builtInRomanceContext:
                return "Contexts"
            case .subscribedMembers, .subscribedQuestionnaires: return "Subscriptions"
            case .questionnairePreferences, .questionnaireMatchmaking: return "Questionnaires"
            case .wantToMeet: return "Want to meet"
            }
        }
    }
}

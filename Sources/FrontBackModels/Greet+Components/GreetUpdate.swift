//
//  UpdateGreetObject.swift
//  akin
//
//  Created by Scott Lydon on 4/12/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Greet {

    public enum Update: Equatable, Codable {
        case errorMessage(String)
        case exitReason(ExitReason)
        case message(Message)
        case viewSetting(ViewSetting)

        public static func == (lhs: Greet.Update, rhs: Greet.Update) -> Bool {
            switch (lhs, rhs) {
            case (let .errorMessage(errorMessage1), let .errorMessage(errorMessage2)):
                return errorMessage1 == errorMessage2
            case (let .exitReason(exitReason1), let .exitReason(exitReason2)):
                return exitReason1 == exitReason2
            case (let .message(greetMessage1), let .message(greetMessage2)):
                return greetMessage1 == greetMessage2
            case (let .viewSetting(viewSetting1), let .viewSetting(viewSetting2)):
                return viewSetting1 == viewSetting2
            default: return false
            }
        }

        public init(
            this: Status,
            otherUser: Status?,
            withinRange: Bool,
            rejectedProposal: Int?,
            viewForProposal: ViewSetting,
            otherUserName: String
        ) {
            guard let otherStatus = otherUser else {
                self = Self.withoutOtherUser(this: this, viewForProposal: viewForProposal)
                return
            }
            switch this {
            // This agreed
            case .confirmedMet:
                self = Self.confirmedMet(otherStatus: otherStatus)
            // This enroute
            case .enroute:
                self = Self.enroute(
                    otherStatus: otherStatus,
                    withinRange: withinRange,
                    otherUserName: otherUserName
                )
            // This exceeded range
            case .exceededRange:
                self = Self.exceededRange(otherStatus: otherStatus)
            // This rejected
            case .rejectedOther:
                self = .exitReason(.rejected(.my))
            // This viewed
            case .viewed:
                self = Self.viewed(
                    otherStatus: otherStatus,
                    rejectedProposal: rejectedProposal,
                    viewForProposal: viewForProposal
                )
            }
        }

        private static func withoutOtherUser(this: Status, viewForProposal: ViewSetting) -> Greet.Update {
            switch this {
            case .exceededRange:
                return .exitReason(.exceededRange(.my))
            case .rejectedOther:
                return .exitReason(.rejected(.my))
            case .enroute:
                return .errorMessage("if the other user is nil, this user should not be enroute")
            case .viewed:
                return .viewSetting(viewForProposal)
            case .confirmedMet:
                return .errorMessage("If this user is confirming that both met, how can the other user be nil?")
            }
        }

        private static func confirmedMet(otherStatus: Status) -> Greet.Update {
            switch otherStatus {
            case .confirmedMet, .enroute:
                return .exitReason(.thisConfirmedMet)
            case .exceededRange:
                return .errorMessage("exceededRange can only happen prior to both user's agreeing to meet.")
            case .rejectedOther:
                return .errorMessage(
                    "if other user rejected, should exit before this user can confirm met.  "
                        + "If confirmed met, it shoudl have navigated away from GreetVC"
                )
            case .viewed:
                return .errorMessage(
                    "in order for this user to confirm meeting the other user, both users would have had to "
                        + "have had enroute status, viewed would be impossible."
                )
            }
        }

        private static func enroute(
            otherStatus: Status,
            withinRange: Bool,
            otherUserName: String
        ) -> Greet.Update {
            switch otherStatus {
            case .confirmedMet:
                return .message(.theySayTheyMet(otherUserName))
            case .enroute:
                return withinRange ? .message(.youAreCloseTo(otherUserName)) : .viewSetting(.inGreet)
            case .exceededRange:
                return .exitReason(.exceededRange(.their))
            case .rejectedOther:
                return .exitReason(.rejected(.their))
            case .viewed:
                return .errorMessage("impossible")
            }
        }

        private static func exceededRange(otherStatus: Status) -> Greet.Update {
            switch otherStatus {
            case .confirmedMet, .enroute:
                return .errorMessage(
                    "impossible, report to mustafa, exceeded range can only occur when viewing or none."
                )
            case .exceededRange, .rejectedOther, .viewed:
                return .exitReason(.exceededRange(.my))
            }
        }

        private static func viewed(
            otherStatus: Status,
            rejectedProposal: Int?,
            viewForProposal: ViewSetting
        ) -> Greet.Update {
            switch otherStatus {
            case .confirmedMet, .enroute:
                return .errorMessage("impossible")
            case .exceededRange:
                return .exitReason(.exceededRange(.their))
            case .rejectedOther:
                return .exitReason(.rejected(.their))
            case .viewed:
                if let time = rejectedProposal {
                    return .message(.cant(time))
                }
                return .viewSetting(viewForProposal)
            }
        }
    }
}

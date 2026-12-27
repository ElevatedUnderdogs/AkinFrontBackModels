//
//  Greet.swift
//  akin
//
//  Created by Scott Lydon on 8/4/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation
import Callable


extension [GreetEvent] {

    func userAgreedTo(meetIn: Int, userID: UUID) -> Bool {
        contains(
            where: { $0.action == .agreedToMeet(meetIn) &&
                $0.actorUserID == userID }
        )
    }

    /// Checks that the events are ordered and in a sequence.
    /// Considered calling it `isSequentialFromZeroNoGapsIfSorted`
    public var isValid: Bool {
        var counter: Int = 1
        for event in self.sorted(by: <) {
            if event.serverSequenceNumber != counter {
                return false
            }
            counter += 1
        }
        return true
    }
}

extension GreetEvent: Comparable {
    public static func < (lhs: AkinFrontBackModels.GreetEvent, rhs: AkinFrontBackModels.GreetEvent) -> Bool {
        lhs.serverSequenceNumber < rhs.serverSequenceNumber
    }
}


public struct Greet: Codable, Equatable, Hashable {

    // MARK - properties

    public var thisUserID: UUID
    public var otherUser: NearbyUser
    public var greetID: UUID

    /// A random greeting method in common between both users in the greet.  If no common methods, then a wave.
    public var method: Greet.Method = .wave

    /// This is the compatibility of the other user to you.
    /// For example, the other user might be 75% compatible as a friend, and 1% compatibility as a romantic partner.
    public var compatitibility: [CompatibilityContext: CompatibilityScore] = [:]
    public var openers: [String] = []
    public var venue: Venue

    public var initiationMethod: InitiationMethod

    /// I presume this user's travel method.   Though it might be the other user's travel method.
    public var travelMethod: TravelMethod
    public var matchMakingMethodVersion: Double

    /// Don't know what this is for...on the lookout.. or what it is measured in..
    public var minutesAway: Int
    public var otherMinutesAway: Int
    public let participantUserIDs: [UUID]
    private(set) public var events: [GreetEvent] = []

    public mutating func add(event: GreetEvent) throws {
        events.append(event)
    }

    public mutating func replace(element tempID: UUID, with updatedElement: GreetEvent) throws {
        if let index = events.firstIndex(where: { $0.eventID == tempID }) {
            events[index] = updatedElement
        } else {
            throw GenericError(text: "We couldn't find an element with id: \(tempID) and events: \(events)")
        }
    }

    /// If their travel time goes beyond this then the greet is auto rejected because someone went the wrong way.
    public var wrongWayThreshold: Int {
        5
    }

    /// If there is a gap equal to this threshold between their travel time updates, then it auto rejects.
    public var notEnoughProgressThreshold: Int {
        10
    }

    // MARK: - Initializer
    public init(
        thisUserID: UUID,
        otherUser: NearbyUser,
        greetID: UUID,
        method: Greet.Method = .wave,
        compatitibility: [CompatibilityContext: CompatibilityScore] = [:],
        openers: [String] = [],
        venue: Venue,
        minutesAway: Int,
        otherMinutesAway: Int,
        initiationMethod: InitiationMethod,
        travelMethod: TravelMethod,
        matchMakingMethodVersion: Double,
        participantUserIDs: [UUID],
        events: [GreetEvent] = []
    ) throws {
        self.otherUser = otherUser
        self.greetID = greetID
        self.method = method
        self.compatitibility = compatitibility
        self.openers = openers
        self.venue = venue
        self.initiationMethod = initiationMethod
        self.travelMethod = travelMethod
        self.matchMakingMethodVersion = matchMakingMethodVersion

        self.minutesAway = minutesAway
        self.otherMinutesAway = otherMinutesAway
        self.participantUserIDs = participantUserIDs
        self.events = events
//        if !self.events.isValid {
//            throw GenericError(text: "events are not valid.")
//        }
        self.thisUserID = thisUserID
    }

    public var latestServerSequenceNumber: Int {
        events.last?.serverSequenceNumber ?? 0
    }

    public init(
        thisUserID: UUID,
        otherUser: NearbyUser,
        greetID: UUID,
        venue: Venue,
        otherMinutesAway: Int,
        minutesAway: Int,
        travelMethod: TravelMethod,
        matchMakingMethodVersion: Double,
        participantUserIDs: [UUID],
        initiationMethod: InitiationMethod,
        events: [GreetEvent] = []
    ) throws {
        self.thisUserID = thisUserID
        self.otherUser = otherUser
        self.greetID = greetID
        self.venue = venue
        self.otherMinutesAway = otherMinutesAway
        self.minutesAway = minutesAway
        self.travelMethod = travelMethod
        self.matchMakingMethodVersion = matchMakingMethodVersion
        self.participantUserIDs = participantUserIDs
        self.events = events
//        if !self.events.isValid {
//            throw GenericError(text: "events are not valid.")
//        }
        self.initiationMethod = initiationMethod
    }

    public var otherUserTravelStatusText: String {
        let lastDistanceUpdate: Int = events
            .filter { $0.actorUserID == otherUser.id }
            .sorted(by: { $0.serverSequenceNumber < $1.serverSequenceNumber })
            .last(where: { $0.action.isTravelTimeUpdate })?
            .action
            .travelTime ?? otherMinutesAway
        return lastDistanceUpdate >= 1 ? "Status: \(lastDistanceUpdate) minute/s away" : "They are at the venue!"
    }
}

typealias Minutes = Int
extension Date {

    fileprivate init?(timeFromNow: Minutes) {
        guard let date = Calendar.current.date(byAdding: .minute, value: timeFromNow, to: Date()) else { return nil}
        self = date
    }

    fileprivate var clockTime: String {
        let dateFormatter = DateFormatter()
        dateFormatter.calendar = .init(identifier: .gregorian)
        dateFormatter.locale = .init(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "h:mm a"
        dateFormatter.timeZone = .current
        return dateFormatter.string(from: self)
    }
}



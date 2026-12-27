//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation
/// The body of a mark: who, and what the member was reading when they marked them.
///
/// IT STILL DECODES A BARE UUID, which is what every client before GOAL_LOOP34 sent and what a
/// TestFlight build in somebody's pocket will keep sending. A payload that only accepted the new
/// object would turn those builds' marks into 400s, which is a worse failure than a row with no
/// prompt line on it.
public struct MarkWantToMeetPayload: Codable, Hashable, Sendable {

    /// The member being marked.
    public let memberId: UUID

    /// What the caller was reading when they marked them, where there was something.
    public let prompt: MeetMarkPrompt?

    /// Memberwise.
    ///
    /// - Parameters:
    ///   - memberId: the member being marked.
    ///   - prompt: what the caller was reading, if anything.
    public init(memberId: UUID, prompt: MeetMarkPrompt? = nil) {
        self.memberId = memberId
        self.prompt = prompt
    }

    /// Decodes the object form, and the bare id older clients send.
    public init(from decoder: any Decoder) throws {
        if let single = try? decoder.singleValueContainer(),
           let identifier = try? single.decode(UUID.self) {
            self.memberId = identifier
            self.prompt = nil
            return
        }
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.memberId = try container.decode(UUID.self, forKey: .memberId)
        self.prompt = try container.decodeIfPresent(MeetMarkPrompt.self, forKey: .prompt)
    }


    /// Writes the bare id when there is no prompt, and the object when there is.
    ///
    /// SO A NEW CLIENT KEEPS WORKING AGAINST AN OLD SERVER. The route decoded a bare UUID until
    /// GOAL_LOOP34, and a server that has not shipped this change answers 400 to an object: a
    /// build that always sent the object would break marking everywhere the server is behind it,
    /// which during a staged rollout is everywhere for a while. A mark with nothing to say about
    /// where it came from is exactly the old request, byte for byte, so it stays the old request.
    public func encode(to encoder: any Encoder) throws {
        guard let prompt else {
            var single = encoder.singleValueContainer()
            try single.encode(memberId)
            return
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(memberId, forKey: .memberId)
        try container.encode(prompt, forKey: .prompt)
    }
}

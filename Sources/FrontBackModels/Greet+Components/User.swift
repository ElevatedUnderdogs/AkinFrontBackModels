//
//  User.swift
//  akin
//
//  Created by Scott Lydon on 8/4/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation
public struct User: Codable {

    // MARK: - Properties

    public var privacy: PrivateDetails?  // Codable
    public var cloudFlareImageURL: String?
    public var firstName: String
    public var lastName: String
    public var id: UUID
    public var email: String
    public var zip: Int?
    public var phoneNumber: Int?
    public var requiredQuestions: [Question] = []  // Codable
    public var birthDate: Date?
    public var meetingSchedule: [Week.Day] = []
    public var dobString: String?

    // MARK: - Inits

    public init(
        cloudFlareImageURL: String? = nil,
        firstName: String,
        lastName: String,
        user_id: UUID,  // swiftlint:disable:this identifier_name
        email: String,
        zip: Int? = nil,
        dob: String? = nil
    ) {
        self.id = user_id
        self.cloudFlareImageURL = cloudFlareImageURL
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.zip = zip
        self.dobString = dob
    }
}

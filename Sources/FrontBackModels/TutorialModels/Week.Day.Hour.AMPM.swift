//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 12/13/24.
//

import Foundation

extension Week.Day.Hour {

    public enum AMPM: String, Codable, CaseIterable {
        case am  // swiftlint:disable:this identifier_name
        case pm  // swiftlint:disable:this identifier_name
    }
}

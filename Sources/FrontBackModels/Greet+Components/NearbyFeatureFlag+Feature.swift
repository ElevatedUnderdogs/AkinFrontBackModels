//
//  NearbyFeatureFlag.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//

import Foundation

extension NearbyFeatureFlag {
    public enum Feature: String, CaseIterable, Sendable {
        case freeze
        case availabilityPause
        case reserve
        case chooseForMe
        case columnLayout
        case liveAvailability
    }
}

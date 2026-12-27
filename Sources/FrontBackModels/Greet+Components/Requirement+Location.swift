//
//  Requirement.swift
//  akin
//
//  Created by Scott Lydon on 8/4/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

extension Requirement {
        public enum Location: Codable, CaseIterable {
            case regular, requiresDeeplinkToSettings, shouldUpgradeToAlways
        }
}

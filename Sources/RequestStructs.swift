//
//  RequestStructs.swift
//
//
//  Created by Scott Lydon on 4/7/24.
//
import Foundation

public typealias UpdateMidGreetSettingsRequest = Greet.Settings

// Helper method to determine the platform
var getPlatform: String {
    var platform = "Unknown"

    #if os(iOS)
    platform = "iOS"
    #elseif os(macOS)
    platform = "macOS"
    #elseif os(tvOS)
    platform = "tvOS"
    #elseif os(watchOS)
    platform = "watchOS"
    #elseif os(Linux)
    platform = "Linux"
    #endif

    #if targetEnvironment(simulator)
    platform += " (Simulator)"
    #endif

    return platform
}

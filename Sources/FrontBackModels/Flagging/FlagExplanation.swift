//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 6/24/25.
//

import Foundation

public struct FlagExplanation: Codable, Hashable, Equatable {
    public let flag: ReportFlag
    public let explanation: String
    public let source: FlagSource
    public let aiConfidence: Double?

    public init(flag: ReportFlag, explanation: String, source: FlagSource, aiConfidence: Double?) {
        self.flag = flag
        self.explanation = explanation
        self.source = source
        self.aiConfidence = aiConfidence
    }
}

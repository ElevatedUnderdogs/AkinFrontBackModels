import Foundation

public struct Assertion: Codable {
    public let assertion: Bool
    public let message: String
    public let file: String
    public let line: Int

    public init(
        assertion: Bool = false,
        message: String,
        file: String = #file,
        line: Int = #line
    ) {
        self.assertion = assertion
        self.message = message
        self.file = file
        self.line = line
    }
}

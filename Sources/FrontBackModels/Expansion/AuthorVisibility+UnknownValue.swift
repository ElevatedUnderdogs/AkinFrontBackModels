import Foundation

extension AuthorVisibility {
    /// Why an inbound visibility value was refused, with the accepted set named.
    ///
    /// A distinct error type rather than a bare string so the server can turn it into a 400 with
    /// the message intact, and the client can show the same sentence, without either of them
    /// spelling out the accepted set a second time and drifting from it.
    public struct UnknownValue: Error, CustomStringConvertible, Sendable {

        /// What arrived.
        public let received: String

        public init(received: String) {
            self.received = received
        }

        /// Generated from the cases, never a literal list. A literal is how a fourth value ships
        /// with a message that names three.
        public var accepted: [String] { AuthorVisibility.allCases.map(\.rawValue) }

        public var description: String {
            """
            \(received.isEmpty ? "An empty string" : "\"\(received)\"") is not a known author \
            visibility. Accepted values are \(accepted.map { "\"\($0)\"" }.joined(separator: " and ")).
            """
        }
    }
}

extension DesignTokenValues {


    /// A point in a shape's unit square: (0, 0) is the top-left corner, (1, 1) the bottom-right.
    /// `horizontal` is a unit point's x and `vertical` its y.
    public struct Point: Codable, Equatable, Hashable, Sendable {
        public let horizontal: Double
        public let vertical: Double

        public init(horizontal: Double, vertical: Double) {
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }

}

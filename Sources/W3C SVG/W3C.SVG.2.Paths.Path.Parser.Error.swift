public import W3C

extension W3C.SVG.`2`.Paths.Path.Parser {
    // UNFROZEN: an error; cases and details will be added
    public struct Error: Swift::Error, Sendable, Equatable {
        public let offset: Int
    }
}

extension W3C.SVG.`2`.Paths.Path.Parser.Error: Swift.Hashable {}

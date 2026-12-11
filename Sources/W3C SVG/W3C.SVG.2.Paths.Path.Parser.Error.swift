public import W3C

extension W3C.SVG.`2`.Paths.Path.Parser {
    @frozen public struct Error: Swift::Error, Sendable, Equatable {
        public let offset: Int
    }
}

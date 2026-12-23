public import W3C

extension W3C.SVG.Types.Transform {

    @frozen public struct List: Sendable, Equatable, CustomStringConvertible {

        public let functions: [W3C.SVG.Types.Transform]

        public init(_ functions: [W3C.SVG.Types.Transform]) {
            self.functions = functions
        }
    }
}

extension W3C.SVG.Types.Transform.List {

    public var description: String {
        var value = ""
        for (index, function) in functions.enumerated() {
            if index > 0 { value += " " }
            value += function.description
        }
        return value
    }
}

extension W3C.SVG.Types.Transform.List: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: W3C.SVG.Types.Transform...) {
        self.init(elements)
    }
}

extension W3C.SVG.Types.Transform.List: Swift.Hashable {}

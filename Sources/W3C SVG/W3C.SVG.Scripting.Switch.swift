public import W3C

extension W3C.SVG.Scripting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Switch: W3C.SVG.Element, Sendable, Equatable {

        public init() {}
    }
}

extension W3C.SVG.Scripting.Switch {

    public static let tagName = "switch"
}

extension W3C.SVG.Scripting.Switch: Swift.Hashable {}

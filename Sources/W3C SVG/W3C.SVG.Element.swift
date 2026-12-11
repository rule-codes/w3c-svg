public import W3C

extension W3C.SVG {
    public protocol Element: Sendable {

        static var tagName: String { get }

        static var isSelfClosing: Bool { get }
    }
}

extension W3C.SVG.Element {

    public static var isSelfClosing: Bool { false }
}

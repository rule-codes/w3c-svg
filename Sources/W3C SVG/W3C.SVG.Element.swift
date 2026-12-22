public import W3C

extension W3C.SVG {
    public protocol Element: Sendable {

        static var tagName: String { get }
    }
}

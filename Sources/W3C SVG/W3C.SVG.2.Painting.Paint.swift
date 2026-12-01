public import W3C

extension W3C.SVG.`2`.Painting {
    /// What a shape's fill or stroke is painted with (SVG 2, section 13.2, `<paint>`).
    public enum Paint: Sendable, Hashable {

        /// Nothing is painted.
        case none

        case color(W3C.SVG.`2`.Types.Color)

        /// A paint server, such as a gradient or a pattern, named by its `id`;
        /// the fallback paints where the server is missing or in error.
        case server(id: String, fallback: W3C.SVG.`2`.Types.Color? = nil)

        /// The fill of the element that references this one (a marker or a `use`).
        case contextFill

        /// The stroke of the element that references this one.
        case contextStroke
    }
}

extension W3C.SVG.`2`.Painting.Paint {

    /// The value of the CSS `color` property where the shape is drawn.
    public static let currentColor: Self = .color(.currentColor)

    public static func hex(_ value: String) -> Self { .color(.hex(value)) }

    public static func named(_ name: String) -> Self { .color(.named(name)) }
}

extension W3C.SVG.`2`.Painting.Paint: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .color(let color):
            return color.description

        case .server(let id, let fallback):
            return "url(#\(id))" + (fallback.map { " \($0)" } ?? "")

        case .contextFill:
            return "context-fill"

        case .contextStroke:
            return "context-stroke"
        }
    }
}

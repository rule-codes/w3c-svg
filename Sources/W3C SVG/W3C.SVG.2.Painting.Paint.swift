public import W3C

extension W3C.SVG.`2`.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Paint: Sendable, Hashable {

        case none

        case color(W3C.SVG.`2`.Types.Color)

        case server(id: String, fallback: W3C.SVG.`2`.Types.Color? = nil)

        case contextFill

        case contextStroke
    }
}

extension W3C.SVG.`2`.Painting.Paint {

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

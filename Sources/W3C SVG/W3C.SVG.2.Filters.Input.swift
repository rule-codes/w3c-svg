public import W3C

extension W3C.SVG.`2`.Filters {
    /// The image a filter primitive reads (the `in` and `in2` attributes): one of the standard inputs,
    /// or the `result` of an earlier primitive in the same filter.
    public enum Input: Sendable, Equatable, CustomStringConvertible {

        case sourceGraphic

        case sourceAlpha

        case backgroundImage

        case backgroundAlpha

        case fillPaint

        case strokePaint

        case result(String)
    }
}

extension W3C.SVG.`2`.Filters.Input {

    public var description: String {
        switch self {
        case .sourceGraphic: return "SourceGraphic"
        case .sourceAlpha: return "SourceAlpha"
        case .backgroundImage: return "BackgroundImage"
        case .backgroundAlpha: return "BackgroundAlpha"
        case .fillPaint: return "FillPaint"
        case .strokePaint: return "StrokePaint"
        case .result(let name): return name
        }
    }
}

extension W3C.SVG.`2`.Filters.Input: ExpressibleByStringLiteral {
    /// The result of an earlier primitive, by its name.
    public init(stringLiteral value: String) {
        self = .result(value)
    }
}

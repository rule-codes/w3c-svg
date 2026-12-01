public import W3C

extension W3C.SVG.`2`.Text.Font {

    /// The value of `font-size`: a length or percentage, or a size keyword.
    public enum Size: Sendable, Equatable, CustomStringConvertible {

        case length(W3C.SVG.`2`.Types.Length)

        case xxSmall

        case xSmall

        case small

        case medium

        case large

        case xLarge

        case xxLarge

        case xxxLarge

        /// One step larger than the parent's size.
        case larger

        /// One step smaller than the parent's size.
        case smaller
    }
}

extension W3C.SVG.`2`.Text.Font.Size {

    public var description: String {
        switch self {
        case .length(let length): return length.description
        case .xxSmall: return "xx-small"
        case .xSmall: return "x-small"
        case .small: return "small"
        case .medium: return "medium"
        case .large: return "large"
        case .xLarge: return "x-large"
        case .xxLarge: return "xx-large"
        case .xxxLarge: return "xxx-large"
        case .larger: return "larger"
        case .smaller: return "smaller"
        }
    }
}

extension W3C.SVG.`2`.Text.Font.Size: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .length(.number(Double(value)))
    }
}

extension W3C.SVG.`2`.Text.Font.Size: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self = .length(.number(value))
    }
}

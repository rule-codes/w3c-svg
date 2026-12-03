public import W3C

extension W3C.SVG.`2`.Types.PreserveAspectRatio {
    /// How the view box is aligned in the viewport, or `none` to stretch it.
    public enum Align: String, Sendable, Equatable {

        case none

        case xMinYMin

        case xMidYMin

        case xMaxYMin

        case xMinYMid

        case xMidYMid

        case xMaxYMid

        case xMinYMax

        case xMidYMax

        case xMaxYMax
    }
}

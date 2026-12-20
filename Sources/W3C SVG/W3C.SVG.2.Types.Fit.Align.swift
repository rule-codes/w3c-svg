public import W3C

extension W3C.SVG.`2`.Types.Fit {
    @frozen public enum Align: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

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

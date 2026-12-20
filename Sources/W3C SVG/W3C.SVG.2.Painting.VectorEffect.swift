public import W3C

extension W3C.SVG.`2`.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum VectorEffect: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case none

        case nonScalingStroke = "non-scaling-stroke"

        case nonScalingSize = "non-scaling-size"

        case nonRotation = "non-rotation"

        case fixedPosition = "fixed-position"
    }
}

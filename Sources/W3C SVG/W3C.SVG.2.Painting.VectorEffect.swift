public import W3C

extension W3C.SVG.`2`.Painting {
    @frozen public enum VectorEffect: String, Sendable, Equatable {

        case none

        case nonScalingStroke = "non-scaling-stroke"

        case nonScalingSize = "non-scaling-size"

        case nonRotation = "non-rotation"

        case fixedPosition = "fixed-position"
    }
}

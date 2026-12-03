public import W3C

extension W3C.SVG.`2`.Painting {
    /// How a shape's drawing reacts to the transforms above it (SVG 2, section 13.9, the `vector-effect` property).
    ///
    /// `nonScalingStroke` keeps the stroke width in screen units when the drawing is scaled.
    public enum VectorEffect: String, Sendable, Equatable {

        case none

        case nonScalingStroke = "non-scaling-stroke"

        case nonScalingSize = "non-scaling-size"

        case nonRotation = "non-rotation"

        case fixedPosition = "fixed-position"
    }
}

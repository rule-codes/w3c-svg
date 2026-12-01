public import W3C

extension W3C.SVG.`2`.Text {

    /// The value of `text-anchor` (SVG 2, section 11.10.1.2): which end of the text sits at its position.
    public enum Anchor: String, Sendable, Equatable {

        case start

        case middle

        case end
    }
}

public import W3C

extension W3C.SVG.`2`.Text {

    /// The value of `dominant-baseline` (SVG 2, section 11.10.2.1, from CSS Inline Layout):
    /// the baseline the text aligns to.
    public enum Baseline: String, Sendable, Equatable {

        case auto

        case textBottom = "text-bottom"

        case alphabetic

        case ideographic

        case middle

        case central

        case mathematical

        case hanging

        case textTop = "text-top"
    }
}

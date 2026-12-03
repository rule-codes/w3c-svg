public import W3C

extension W3C.SVG.`2`.Filters.Morphology {
    /// Whether the image is thinned or fattened (the `operator` attribute of `feMorphology`).
    public enum Operator: String, Sendable, Equatable {

        case erode

        case dilate
    }
}

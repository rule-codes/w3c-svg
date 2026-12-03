public import W3C

extension W3C.SVG.`2`.Animation {
    /// Whether each repetition builds on the last one (the `accumulate` attribute).
    public enum Accumulate: String, Sendable, Equatable {

        case none

        case sum
    }
}

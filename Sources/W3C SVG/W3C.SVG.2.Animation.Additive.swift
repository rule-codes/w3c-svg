public import W3C

extension W3C.SVG.`2`.Animation {
    @frozen public enum Additive: String, Sendable, Equatable {

        case replace

        case sum
    }
}

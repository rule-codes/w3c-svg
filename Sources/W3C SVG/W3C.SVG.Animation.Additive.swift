public import W3C

extension W3C.SVG.Animation {
    @frozen public enum Additive: String, Equatable, W3C.SVG.Keyword {

        case replace

        case sum
    }
}

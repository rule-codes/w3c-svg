public import W3C

extension W3C.SVG.Filters {
    @frozen public enum Channel: String, Sendable, Equatable, W3C.SVG.Keyword {

        case r = "R"

        case g = "G"

        case b = "B"

        case a = "A"
    }
}

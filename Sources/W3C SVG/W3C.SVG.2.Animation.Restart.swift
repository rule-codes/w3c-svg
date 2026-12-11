public import W3C

extension W3C.SVG.`2`.Animation {
    @frozen public enum Restart: String, Sendable, Equatable {

        case always

        case whenNotActive

        case never
    }
}

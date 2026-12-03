public import W3C

extension W3C.SVG.`2`.Animation {
    /// When the animation may start again (the `restart` attribute).
    public enum Restart: String, Sendable, Equatable {

        case always

        case whenNotActive

        case never
    }
}

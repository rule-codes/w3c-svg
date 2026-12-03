public import W3C

extension W3C.SVG.`2`.Rendering {
    /// Whether a group blends as its own layer (Compositing and Blending 1, the `isolation` property).
    public enum Isolation: String, Sendable, Equatable {

        case auto

        case isolate
    }
}

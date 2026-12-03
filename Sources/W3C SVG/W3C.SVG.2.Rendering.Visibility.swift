public import W3C

extension W3C.SVG.`2`.Rendering {
    /// Whether an element is painted (SVG 2, section 3.8, the `visibility` property).
    /// 
    /// A hidden element still takes part in layout and its children can be made visible.
    public enum Visibility: String, Sendable, Equatable {

        case visible

        case hidden

        case collapse
    }
}

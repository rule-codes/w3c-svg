public import W3C

extension W3C.SVG.`2`.Rendering {
    /// Whether and how an element is laid out (SVG 2, section 3.7, the `display` property).
    /// 
    /// In SVG every value but `none` renders the element; `none` removes it and its children.
    public enum Display: String, Sendable, Equatable {

        case inline

        case block

        case contents

        case none

        case inlineBlock = "inline-block"

        case flowRoot = "flow-root"

        case listItem = "list-item"

        case flex

        case inlineFlex = "inline-flex"

        case grid

        case inlineGrid = "inline-grid"

        case table
    }
}

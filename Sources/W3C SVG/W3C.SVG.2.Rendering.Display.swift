public import W3C

extension W3C.SVG.`2`.Rendering {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Display: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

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

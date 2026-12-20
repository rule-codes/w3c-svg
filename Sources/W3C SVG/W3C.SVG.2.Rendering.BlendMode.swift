public import W3C

extension W3C.SVG.`2`.Rendering {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum BlendMode: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case normal

        case multiply

        case screen

        case overlay

        case darken

        case lighten

        case colorDodge = "color-dodge"

        case colorBurn = "color-burn"

        case hardLight = "hard-light"

        case softLight = "soft-light"

        case difference

        case exclusion

        case hue

        case saturation

        case color

        case luminosity
    }
}

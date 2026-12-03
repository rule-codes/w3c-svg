public import W3C

extension W3C.SVG.`2`.Rendering {
    /// How an element's colours mix with what is behind it (Compositing and Blending 1, the `mix-blend-mode` property and the `mode` of `feBlend`).
    public enum BlendMode: String, Sendable, Equatable {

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

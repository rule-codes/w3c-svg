public import W3C

extension W3C.SVG.`2`.Interactivity {
    /// The pointer shown over an element (SVG 2, section 15.8, the `cursor` property, with the keywords of CSS Basic User Interface 4).
    /// 
    /// A cursor image by `url(...)` can be written with `.attribute("cursor", ...)`.
    public enum Cursor: String, Sendable, Equatable {

        case auto

        case `default`

        case none

        case contextMenu = "context-menu"

        case help

        case pointer

        case progress

        case wait

        case cell

        case crosshair

        case text

        case verticalText = "vertical-text"

        case alias

        case copy

        case move

        case noDrop = "no-drop"

        case notAllowed = "not-allowed"

        case grab

        case grabbing

        case eResize = "e-resize"

        case nResize = "n-resize"

        case neResize = "ne-resize"

        case nwResize = "nw-resize"

        case sResize = "s-resize"

        case seResize = "se-resize"

        case swResize = "sw-resize"

        case wResize = "w-resize"

        case ewResize = "ew-resize"

        case nsResize = "ns-resize"

        case neswResize = "nesw-resize"

        case nwseResize = "nwse-resize"

        case colResize = "col-resize"

        case rowResize = "row-resize"

        case allScroll = "all-scroll"

        case zoomIn = "zoom-in"

        case zoomOut = "zoom-out"
    }
}

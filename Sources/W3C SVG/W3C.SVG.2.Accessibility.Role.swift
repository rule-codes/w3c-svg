public import W3C

extension W3C.SVG.`2`.Accessibility {
    /// What an element is to assistive technology (the `role` attribute, WAI-ARIA 1.2 and Graphics ARIA 1.0).
    ///
    /// The common roles for drawings are named here; any other role is `Role(rawValue:)`.
    public struct Role: RawRepresentable, Sendable, Hashable {

        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension W3C.SVG.`2`.Accessibility.Role {

    /// A whole drawing that has meaning of its own, such as a chart or a map.
    public static let graphicsDocument = Self(rawValue: "graphics-document")

    /// A part of a drawing made of several shapes, such as one bar of a chart.
    public static let graphicsObject = Self(rawValue: "graphics-object")

    /// A shape whose meaning is the symbol it shows, such as an icon.
    public static let graphicsSymbol = Self(rawValue: "graphics-symbol")

    /// A single image, described as a whole by its label.
    public static let img = Self(rawValue: "img")

    /// Drawn only for its look: hidden from assistive technology.
    public static let presentation = Self(rawValue: "presentation")

    /// The same as `presentation`.
    public static let none = Self(rawValue: "none")

    public static let group = Self(rawValue: "group")

    public static let list = Self(rawValue: "list")

    public static let listitem = Self(rawValue: "listitem")

    public static let link = Self(rawValue: "link")

    public static let button = Self(rawValue: "button")

    public static let heading = Self(rawValue: "heading")

    public static let figure = Self(rawValue: "figure")

    public static let region = Self(rawValue: "region")

    public static let note = Self(rawValue: "note")

    public static let table = Self(rawValue: "table")

    public static let row = Self(rawValue: "row")

    public static let cell = Self(rawValue: "cell")

    public static let columnheader = Self(rawValue: "columnheader")

    public static let rowheader = Self(rawValue: "rowheader")

    public static let tooltip = Self(rawValue: "tooltip")

    public static let status = Self(rawValue: "status")

    public static let math = Self(rawValue: "math")
}

public import W3C

extension W3C.SVG.`2`.Accessibility {
    @frozen public struct Role: Sendable, Hashable, W3C.SVG.`2`.Keyword {

        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension W3C.SVG.`2`.Accessibility.Role {

    public static let graphicsDocument = Self(rawValue: "graphics-document")

    public static let graphicsObject = Self(rawValue: "graphics-object")

    public static let graphicsSymbol = Self(rawValue: "graphics-symbol")

    public static let img = Self(rawValue: "img")

    public static let presentation = Self(rawValue: "presentation")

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

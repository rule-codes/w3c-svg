public import W3C_SVG

extension W3C.SVG {
    public enum Laws {}
}

extension W3C.SVG.Laws {
    public static func element<Element: W3C.SVG.Element>(_ type: Element.Type) -> Bool {
        let name = Element.tagName
        return name.first?.isLetter == true && name.allSatisfy { $0.isLetter || $0.isNumber || $0 == "-" }
    }

    public static func channel<Channel: W3C.SVG.Filters.TransferChannel>(_ type: Channel.Type) -> Bool {
        Channel.tagName.hasPrefix("feFunc") && Channel.tagName.count == 7
    }

    public static func keyword<Keyword: W3C.SVG.Keyword>(_ keyword: Keyword) -> Bool {
        Keyword(rawValue: keyword.spelling)?.rawValue == keyword.rawValue
    }
}

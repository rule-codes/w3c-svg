import Parser
public import W3C

extension W3C.SVG.Types.Length.Parse {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Output: Sendable, Equatable {
        case number(Double)
        case percentage(Double)
        case px(Double)
        case em(Double)
        case ex(Double)
        case pt(Double)
        case pc(Double)
        case mm(Double)
        case cm(Double)
        case `in`(Double)
    }
}

extension W3C.SVG.Types.Length.Parse.Output: Swift.Hashable where Input: Swift.Hashable {}

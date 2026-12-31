import Parser
public import W3C

extension W3C.SVG.Types.Color.Parse {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Output: Sendable {
        case hex(Input)
        case rgb(r: Int, g: Int, b: Int)
        case rgba(r: Int, g: Int, b: Int, a: Double)
        case currentColor
        case none
        case named(Input)
    }
}

extension W3C.SVG.Types.Color.Parse.Output: Swift.Equatable where Input: Swift.Equatable {}
extension W3C.SVG.Types.Color.Parse.Output: Swift.Hashable where Input: Swift.Hashable {}

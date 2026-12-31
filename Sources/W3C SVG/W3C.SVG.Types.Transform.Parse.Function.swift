import Parser
public import W3C

extension W3C.SVG.Types.Transform.Parse {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Function: Sendable, Equatable {
        case translate(tx: Double, ty: Double)
        case rotate(angle: Double, cx: Double, cy: Double)
        case scale(sx: Double, sy: Double)
        case skewX(angle: Double)
        case skewY(angle: Double)
        case matrix(a: Double, b: Double, c: Double, d: Double, e: Double, f: Double)
    }
}

extension W3C.SVG.Types.Transform.Parse.Function: Swift.Hashable where Input: Swift.Hashable {}

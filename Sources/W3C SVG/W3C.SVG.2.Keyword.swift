public import W3C

extension W3C.SVG.`2` {
    public protocol Keyword: RawRepresentable where RawValue == String {}
}

extension W3C.SVG.`2`.Keyword {
    @inlinable
    public var spelling: String { rawValue }
}

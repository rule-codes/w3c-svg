public import W3C

extension W3C.SVG {
    public protocol Keyword: RawRepresentable where RawValue == String {}
}

extension W3C.SVG.Keyword {
    @inlinable
    public var spelling: String { rawValue }
}

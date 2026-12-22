public import W3C

extension W3C.SVG.`2`.Types {
    @frozen public struct Fit: Sendable, Equatable, CustomStringConvertible {

        public let align: Align

        public let meetOrSlice: MeetOrSlice?

        public init(_ align: Align, _ meetOrSlice: MeetOrSlice? = nil) {
            self.align = align
            self.meetOrSlice = meetOrSlice
        }
    }
}

extension W3C.SVG.`2`.Types.Fit {

    public static let stretch = Self(.none)

    public static let xMidYMidMeet = Self(.xMidYMid, .meet)

    public static let xMidYMidSlice = Self(.xMidYMid, .slice)

    public var description: String {
        guard let meetOrSlice else { return align.rawValue }
        return align.rawValue + " " + meetOrSlice.rawValue
    }
}

extension W3C.SVG.`2`.Types.Fit: Swift.Hashable {}

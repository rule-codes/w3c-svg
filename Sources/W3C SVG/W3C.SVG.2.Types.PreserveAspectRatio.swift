public import W3C

extension W3C.SVG.`2`.Types {
    /// How a view box is fitted into its viewport (SVG 2, section 8.7, the `preserveAspectRatio` attribute).
    public struct PreserveAspectRatio: Sendable, Equatable, CustomStringConvertible {

        public let align: Align

        public let meetOrSlice: MeetOrSlice?

        public init(_ align: Align, _ meetOrSlice: MeetOrSlice? = nil) {
            self.align = align
            self.meetOrSlice = meetOrSlice
        }
    }
}

extension W3C.SVG.`2`.Types.PreserveAspectRatio {

    /// Stretch the view box to fill the viewport, the value `none`.
    ///
    /// Not named `none`, so that on an optional field it is not read as `Optional.none`.
    public static let stretch = Self(.none)

    /// Centre the whole view box, the default.
    public static let xMidYMidMeet = Self(.xMidYMid, .meet)

    /// Centre the view box and fill the viewport, cutting off what falls outside.
    public static let xMidYMidSlice = Self(.xMidYMid, .slice)

    public var description: String {
        guard let meetOrSlice else { return align.rawValue }
        return align.rawValue + " " + meetOrSlice.rawValue
    }
}

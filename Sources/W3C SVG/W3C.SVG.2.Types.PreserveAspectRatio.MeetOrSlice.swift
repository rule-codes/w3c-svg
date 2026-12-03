public import W3C

extension W3C.SVG.`2`.Types.PreserveAspectRatio {
    /// Whether the whole view box is shown (`meet`) or the viewport is filled and the rest cut off (`slice`).
    public enum MeetOrSlice: String, Sendable, Equatable {

        case meet

        case slice
    }
}

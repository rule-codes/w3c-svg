public import W3C

extension W3C.SVG.Types.Fit {
    @frozen public enum MeetOrSlice: String, Sendable, Equatable, W3C.SVG.Keyword {

        case meet

        case slice
    }
}

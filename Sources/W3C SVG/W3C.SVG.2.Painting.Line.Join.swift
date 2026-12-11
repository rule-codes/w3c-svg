public import W3C

extension W3C.SVG.`2`.Painting.Line {

    @frozen public enum Join: String, Sendable, Equatable {

        case miter

        case round

        case bevel
    }
}

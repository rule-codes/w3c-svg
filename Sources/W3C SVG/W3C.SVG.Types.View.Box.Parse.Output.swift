import Parser
public import W3C

extension W3C.SVG.Types.View.Box.Parse {
    @frozen public struct Output: Equatable {
        public let minX: Double
        public let minY: Double
        public let width: Double
        public let height: Double

        @inlinable
        public init(minX: Double, minY: Double, width: Double, height: Double) {
            self.minX = minX
            self.minY = minY
            self.width = width
            self.height = height
        }
    }
}

extension W3C.SVG.Types.View.Box.Parse.Output: Swift.Hashable where Input: Swift.Hashable {}

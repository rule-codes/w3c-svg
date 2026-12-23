public import W3C

extension W3C.SVG.Filters {

    public protocol TransferChannel: Sendable {

        static var tagName: String { get }
    }
}

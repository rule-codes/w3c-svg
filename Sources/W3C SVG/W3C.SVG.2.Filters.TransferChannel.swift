public import W3C

extension W3C.SVG.`2`.Filters {

    /// The channel a transfer function remaps, which names its element.
    public protocol TransferChannel: Sendable {

        static var tagName: String { get }
    }
}

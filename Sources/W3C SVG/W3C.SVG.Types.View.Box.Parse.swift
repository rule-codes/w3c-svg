public import Parser
public import W3C

extension W3C.SVG.Types.View.Box {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parse<Input: Collection.Slice.`Protocol`>: Sendable
    where Input: Sendable, Input.Element == UInt8 {
        @inlinable
        public init() {}
    }
}

extension W3C.SVG.Types.View.Box.Parse {
    public typealias Error = __W3CSVGTypesViewBoxParseError

}

extension W3C.SVG.Types.View.Box.Parse: Parsing {

    public typealias Failure = W3C.SVG.Types.View.Box.Parse<Input>.Error

    @inlinable
    public func parse(_ input: inout Input) throws(Failure) -> Output {
        W3C.SVG.Whitespace.skip(commaIn: &input)

        guard input.startIndex < input.endIndex else { throw .expectedFourNumbers }
        let minX: Double
        do throws(W3C.SVG.Parse.Number<Input>.Failure) {
            minX = try W3C.SVG.Parse.Number<Input>().parse(&input)
        } catch {
            throw .numberError(error)
        }
        W3C.SVG.Whitespace.skip(commaIn: &input)

        guard input.startIndex < input.endIndex else { throw .expectedFourNumbers }
        let minY: Double
        do throws(W3C.SVG.Parse.Number<Input>.Failure) {
            minY = try W3C.SVG.Parse.Number<Input>().parse(&input)
        } catch {
            throw .numberError(error)
        }
        W3C.SVG.Whitespace.skip(commaIn: &input)

        guard input.startIndex < input.endIndex else { throw .expectedFourNumbers }
        let width: Double
        do throws(W3C.SVG.Parse.Number<Input>.Failure) {
            width = try W3C.SVG.Parse.Number<Input>().parse(&input)
        } catch {
            throw .numberError(error)
        }
        W3C.SVG.Whitespace.skip(commaIn: &input)

        guard input.startIndex < input.endIndex else { throw .expectedFourNumbers }
        let height: Double
        do throws(W3C.SVG.Parse.Number<Input>.Failure) {
            height = try W3C.SVG.Parse.Number<Input>().parse(&input)
        } catch {
            throw .numberError(error)
        }

        guard width >= 0, height >= 0 else { throw .negativeSize }

        return Output(minX: minX, minY: minY, width: width, height: height)
    }

}

extension W3C.SVG.Types.View.Box.Parse: Swift.Equatable where Input: Swift.Equatable {}
extension W3C.SVG.Types.View.Box.Parse: Swift.Hashable where Input: Swift.Hashable {}

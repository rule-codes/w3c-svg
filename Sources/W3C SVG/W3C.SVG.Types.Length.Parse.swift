public import Parser
public import W3C

extension W3C.SVG.Types.Length {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parse<Input: Collection.Slice.`Protocol`>: Sendable
    where Input: Sendable, Input.Element == UInt8 {
        @inlinable
        public init() {}
    }
}

extension W3C.SVG.Types.Length.Parse {

    public typealias Error = __W3CSVGTypesLengthParseError
}

extension W3C.SVG.Types.Length.Parse: Parsing {

    public typealias Failure = W3C.SVG.Types.Length.Parse<Input>.Error

    @inlinable
    public func parse(_ input: inout Input) throws(Failure) -> Output {
        let value: Double
        do throws(W3C.SVG.Parse.Number<Input>.Failure) {
            value = try W3C.SVG.Parse.Number<Input>().parse(&input)
        } catch {
            throw .numberError(error)
        }

        if input.startIndex < input.endIndex && input[input.startIndex] == 0x25 {
            input = input[input.index(after: input.startIndex)...]
            return .percentage(value)
        }

        guard input.startIndex < input.endIndex else {
            return .number(value)
        }
        let a = input[input.startIndex]
        var next = input.index(after: input.startIndex)
        guard next < input.endIndex else {
            return .number(value)
        }
        let b = input[next]

        let aLower = a | 0x20
        let bLower = b | 0x20

        let unit: Output
        switch (aLower, bLower) {
        case (0x70, 0x78): unit = .px(value)
        case (0x65, 0x6D): unit = .em(value)
        case (0x65, 0x78): unit = .ex(value)
        case (0x70, 0x74): unit = .pt(value)
        case (0x70, 0x63): unit = .pc(value)
        case (0x6D, 0x6D): unit = .mm(value)
        case (0x63, 0x6D): unit = .cm(value)
        case (0x69, 0x6E): unit = .in(value)
        default: return .number(value)
        }

        input.formIndex(after: &next)
        input = input[next...]
        return unit
    }
}

extension W3C.SVG.Types.Length.Parse: Swift.Equatable where Input: Swift.Equatable {}
extension W3C.SVG.Types.Length.Parse: Swift.Hashable where Input: Swift.Hashable {}

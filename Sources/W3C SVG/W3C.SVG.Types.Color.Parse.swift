public import Parser
public import W3C

extension W3C.SVG.Types.Color {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parse<Input: Collection.Slice.`Protocol`>: Sendable
    where Input: Sendable, Input.Element == UInt8 {
        @inlinable
        public init() {}
    }
}

extension W3C.SVG.Types.Color.Parse {
    public typealias Error = __W3CSVGTypesColorParseError

}

extension W3C.SVG.Types.Color.Parse: Parsing {

    public typealias Failure = W3C.SVG.Types.Color.Parse<Input>.Error

    @inlinable
    public func parse(_ input: inout Input) throws(Failure) -> Output {
        guard input.startIndex < input.endIndex else { throw .empty }

        let first = input[input.startIndex]

        if first == 0x23 {
            input = input[input.index(after: input.startIndex)...]
            let digits = input
            var count = 0
            while input.startIndex < input.endIndex {
                let byte = input[input.startIndex]
                let isHex =
                    (byte >= 0x30 && byte <= 0x39)
                    || (byte >= 0x41 && byte <= 0x46)
                    || (byte >= 0x61 && byte <= 0x66)
                guard isHex else { break }
                input = input[input.index(after: input.startIndex)...]
                count += 1
            }
            guard count == 3 || count == 4 || count == 6 || count == 8 else { throw .invalidHex }
            return .hex(digits[digits.startIndex..<input.startIndex])
        }

        let word = input
        while input.startIndex < input.endIndex {
            let byte = input[input.startIndex]
            let isAlpha =
                (byte >= 0x41 && byte <= 0x5A)
                || (byte >= 0x61 && byte <= 0x7A)
            guard isAlpha else { break }
            input = input[input.index(after: input.startIndex)...]
        }

        guard word.startIndex < input.startIndex else { throw .empty }
        let name = word[word.startIndex..<input.startIndex]

        if Self._isKeyword(name, 0x72, 0x67, 0x62) {
            return try Self._parseRGBFunction(&input, requiresAlpha: false)
        }
        if Self._isKeyword(name, 0x72, 0x67, 0x62, 0x61) {
            return try Self._parseRGBFunction(&input, requiresAlpha: true)
        }
        if Self._isKeyword(
            name,
            0x63,
            0x75,
            0x72,
            0x72,
            0x65,
            0x6E,
            0x74,
            0x63,
            0x6F,
            0x6C,
            0x6F,
            0x72
        ) {
            return .currentColor
        }
        if Self._isKeyword(name, 0x6E, 0x6F, 0x6E, 0x65) {
            return .none
        }

        return .named(name)
    }

    @inlinable
    package static func _isKeyword(_ slice: Input, _ bytes: UInt8...) -> Bool {
        var idx = slice.startIndex
        for expected in bytes {
            guard idx < slice.endIndex else { return false }
            guard (slice[idx] | 0x20) == expected else { return false }
            slice.formIndex(after: &idx)
        }
        return idx == slice.endIndex
    }

    @inlinable
    package static func _parseRGBFunction(_ input: inout Input, requiresAlpha: Bool) throws(Failure) -> Output {
        W3C.SVG.Whitespace.skip(&input)
        guard Self._skip(0x28, in: &input) else { throw .expectedOpenParen }

        W3C.SVG.Whitespace.skip(&input)
        let r = try Self._parseChannel(&input)
        W3C.SVG.Whitespace.skip(&input)
        let isCommaSeparated = Self._skip(0x2C, in: &input)
        let g = try Self._parseNextChannel(&input, afterComma: isCommaSeparated)
        W3C.SVG.Whitespace.skip(&input)
        if isCommaSeparated {
            guard Self._skip(0x2C, in: &input) else { throw .expectedComma }
        }
        let b = try Self._parseNextChannel(&input, afterComma: isCommaSeparated)

        W3C.SVG.Whitespace.skip(&input)
        var alpha: Double?
        if Self._skip(isCommaSeparated ? 0x2C : 0x2F, in: &input) {
            W3C.SVG.Whitespace.skip(&input)
            alpha = Swift.min(Swift.max(try Self._parseComponent(&input, whole: 1), 0), 1)
            W3C.SVG.Whitespace.skip(&input)
        } else if requiresAlpha {
            throw .expectedComma
        }

        guard Self._skip(0x29, in: &input) else { throw .expectedCloseParen }

        guard let alpha else { return .rgb(r: r, g: g, b: b) }
        return .rgba(r: r, g: g, b: b, a: alpha)
    }

    @inlinable
    package static func _skip(_ byte: UInt8, in input: inout Input) -> Bool {
        guard input.startIndex < input.endIndex, input[input.startIndex] == byte else { return false }
        input = input[input.index(after: input.startIndex)...]
        return true
    }

    @inlinable
    package static func _parseNextChannel(_ input: inout Input, afterComma: Bool) throws(Failure) -> Int {
        W3C.SVG.Whitespace.skip(&input)
        if !afterComma {
            guard input.startIndex < input.endIndex else { throw .expectedComma }
            let byte = input[input.startIndex]
            guard (byte >= 0x30 && byte <= 0x39) || byte == 0x2B || byte == 0x2D || byte == 0x2E else { throw .expectedComma }
        }
        return try Self._parseChannel(&input)
    }

    @inlinable
    package static func _parseChannel(_ input: inout Input) throws(Failure) -> Int {
        let value = try Self._parseComponent(&input, whole: 255)
        return Int(Swift.min(Swift.max(value, 0), 255).rounded())
    }

    @inlinable
    package static func _parseComponent(_ input: inout Input, whole: Double) throws(Failure) -> Double {
        let value: Double
        do throws(W3C.SVG.Parse.Number<Input>.Failure) {
            value = try W3C.SVG.Parse.Number<Input>().parse(&input)
        } catch {
            throw .expectedNumber
        }
        guard Self._skip(0x25, in: &input) else { return value }
        return value * whole / 100
    }

}

extension W3C.SVG.Types.Color.Parse: Swift.Equatable where Input: Swift.Equatable {}
extension W3C.SVG.Types.Color.Parse: Swift.Hashable where Input: Swift.Hashable {}

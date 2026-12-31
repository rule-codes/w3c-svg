public import ASCII_Grammar
public import Byte
public import Parser
public import W3C

extension W3C.SVG.Parse {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Number<Input: Collection.Slice.`Protocol`>: Sendable
    where Input: Sendable, Input.Element == UInt8 {
        @inlinable
        public init() {}
    }
}

extension W3C.SVG.Parse.Number {
    public typealias Output = Double
    public typealias Error = __W3CSVGParseNumberError
}

extension W3C.SVG.Parse.Number: Parsing {

    public typealias Failure = W3C.SVG.Parse.Number<Input>.Error

    @inlinable
    public func parse(_ input: inout Input) throws(Failure) -> Output {
        let text = input

        if input.startIndex < input.endIndex {
            let byte = input[input.startIndex]
            if byte == 0x2D || byte == 0x2B {
                input = input[input.index(after: input.startIndex)...]
            }
        }

        var hasDigits = Self._skipDigits(&input)

        if input.startIndex < input.endIndex && input[input.startIndex] == 0x2E {
            input = input[input.index(after: input.startIndex)...]
            if Self._skipDigits(&input) { hasDigits = true }
        }

        guard hasDigits else { throw .expectedDigit }

        if input.startIndex < input.endIndex {
            let byte = input[input.startIndex]
            if byte == 0x65 || byte == 0x45 {
                let beforeExponent = input
                input = input[input.index(after: input.startIndex)...]

                if input.startIndex < input.endIndex {
                    let sign = input[input.startIndex]
                    if sign == 0x2D || sign == 0x2B {
                        input = input[input.index(after: input.startIndex)...]
                    }
                }

                if !Self._skipDigits(&input) { input = beforeExponent }
            }
        }

        return try Self._value(of: text, upTo: input.startIndex)
    }

    @inlinable
    package static func _skipDigits(_ input: inout Input) -> Bool {
        var skipped = false
        while input.startIndex < input.endIndex {
            let byte = input[input.startIndex]
            guard byte >= 0x30 && byte <= 0x39 else { break }
            input = input[input.index(after: input.startIndex)...]
            skipped = true
        }
        return skipped
    }

    @inlinable
    package static func _value(of text: Input, upTo end: Input.Index) throws(Failure) -> Double {
        var short = InlineArray<64, Byte>(repeating: Byte(bitPattern: 0))
        var long: [Byte] = []
        var count = 0
        var index = text.startIndex
        while index < end {
            let byte = Byte(bitPattern: text[index])
            if count < short.count {
                short[count] = byte
            } else {
                if long.isEmpty {
                    for position in short.indices { long.append(short[position]) }
                }
                long.append(byte)
            }
            count += 1
            index = text.index(after: index)
        }
        do throws(ASCII.Decimal.Float.Error) {
            guard long.isEmpty else { return try ASCII.Decimal.Float.parse(long.span) }
            return try ASCII.Decimal.Float.parse(short.span.extracting(first: count))
        } catch {
            throw .expectedDigit
        }
    }
}

extension W3C.SVG.Parse.Number: Swift.Equatable where Input: Swift.Equatable {}
extension W3C.SVG.Parse.Number: Swift.Hashable where Input: Swift.Hashable {}

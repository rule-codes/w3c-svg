public import Parser
public import W3C

extension W3C.SVG {
    @usableFromInline
    package enum Whitespace {}
}

extension W3C.SVG.Whitespace {
    @inlinable
    package static func contains(_ byte: UInt8) -> Bool {
        byte == 0x20 || byte == 0x09 || byte == 0x0A || byte == 0x0C || byte == 0x0D
    }

    @inlinable
    package static func skip<Input: Collection.Slice.`Protocol`>(_ input: inout Input) where Input.Element == UInt8 {
        while input.startIndex < input.endIndex, Self.contains(input[input.startIndex]) {
            input = input[input.index(after: input.startIndex)...]
        }
    }

    @inlinable
    package static func skip<Input: Collection.Slice.`Protocol`>(commaIn input: inout Input) where Input.Element == UInt8 {
        Self.skip(&input)
        if input.startIndex < input.endIndex && input[input.startIndex] == 0x2C {
            input = input[input.index(after: input.startIndex)...]
        }
        Self.skip(&input)
    }
}

import Collection
import Index
import Iterator
import Ordinal
import Tagged
import Testing

@testable import W3C_SVG

struct ByteSlice: Sendable {
    let bytes: [UInt8]
    let start: Int
    let end: Int

    init(_ text: String) {
        bytes = Array(text.utf8)
        start = 0
        end = bytes.count
    }

    init(bytes: [UInt8], start: Int, end: Int) {
        self.bytes = bytes
        self.start = start
        self.end = end
    }
}

extension ByteSlice: Collection.`Protocol` {
    typealias Element = UInt8

    var startIndex: Index::Index<UInt8> { Index::Index<UInt8>(_unchecked: Ordinal::Ordinal(UInt(start))) }
    var endIndex: Index::Index<UInt8> { Index::Index<UInt8>(_unchecked: Ordinal::Ordinal(UInt(end))) }

    subscript(_ position: Index::Index<UInt8>) -> UInt8 {
        bytes[Int(bitPattern: position)]
    }

    func index(after i: Index::Index<UInt8>) -> Index::Index<UInt8> {
        i.successor.saturating()
    }

    @_lifetime(borrow self)
    borrowing func makeIterator() -> Iterator::Iterator.Chunk<UInt8> {
        Iterator::Iterator.Chunk(bytes.span.extracting(start..<end))
    }
}

extension ByteSlice: Collection.Slice.`Protocol` {
    subscript(bounds: Range<Index::Index<UInt8>>) -> Self {
        Self(
            bytes: bytes,
            start: Int(bitPattern: bounds.lowerBound),
            end: Int(bitPattern: bounds.upperBound)
        )
    }
}

enum `Number Exponent Bound Tests` {}

extension `Number Exponent Bound Tests` {
    @Suite
    struct `Number and integer bounds` {
        private static func number(_ text: String) throws -> Double {
            var input = ByteSlice(text)
            return try W3C.SVG.Parse.Number<ByteSlice>().parse(&input)
        }

        @Test
        func `a huge positive exponent is infinity without looping per unit of exponent`() throws {
            #expect(try Self.number("1e999999999999") == .infinity)
        }

        @Test
        func `a huge negative exponent is zero`() throws {
            #expect(try Self.number("1e-999999999999") == 0)
        }

        @Test
        func `an exponent longer than Int is not wrapped into a crash`() throws {
            #expect(try Self.number("1e99999999999999999999999") == .infinity)
        }

        @Test
        func `the largest exponent that is read in full is not wrapped`() throws {
            #expect(try Self.number("1e3999") == .infinity)
            #expect(try Self.number("1e-3999") == 0)
        }

        @Test
        func `zero stays zero whatever its exponent`() throws {
            #expect(try Self.number("0e400") == 0)
            #expect(try Self.number("0e-400") == 0)
        }

        @Test
        func `a number may have a sign and leaves an exponent marker without digits unread`() throws {
            #expect(try Self.number("+1.25") == 1.25)
            #expect(try Self.number("1e+2") == 100)
            for (text, value) in [("2em", 2.0), ("-2e", -2), ("-2e-", -2)] {
                var input = ByteSlice(text)
                #expect(try W3C.SVG.Parse.Number<ByteSlice>().parse(&input) == value)
                #expect(input.start == text.utf8.count - (text.hasSuffix("-") ? 2 : text.hasSuffix("m") ? 2 : 1))
            }
        }

        @Test
        func `an ordinary exponent is exact`() throws {
            #expect(try Self.number("1.5e3") == 1500)
            #expect(try Self.number("25e-2") == 0.25)
            #expect(try Self.number("1.0625e10") == 10_625_000_000)
        }

        @Test
        func `an rgb component longer than Int clamps to 255 instead of wrapping`() throws {
            var input = ByteSlice("rgb(99999999999999999999999, 0, 0)")
            let color = try W3C.SVG.Types.Color.Parse<ByteSlice>().parse(&input)
            guard case .rgb(let r, let g, let b) = color else {
                Issue.record("expected an rgb color, got \(color)")
                return
            }
            #expect(r == 255)
            #expect(g == 0 && b == 0)
        }
    }
}

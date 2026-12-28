import Collection
import Testing

@testable import W3C_SVG

enum `W3C.SVG.Types.Color.Parse Tests` {}

extension `W3C.SVG.Types.Color.Parse Tests` {
    @Suite
    struct `Hex and rgb colors` {
        private static func parse(
            _ text: String
        ) throws(W3C.SVG.Types.Color.Parse<ByteSlice>.Failure) -> W3C.SVG.Types.Color.Parse<ByteSlice>.Output {
            var input = ByteSlice(text)
            return try W3C.SVG.Types.Color.Parse<ByteSlice>().parse(&input)
        }

        @Test
        func `hex colors of 3, 4, 6 and 8 digits are accepted`() throws {
            for text in ["#abc", "#abcd", "#aabbcc", "#aabbccdd"] {
                guard case .hex(let digits) = try Self.parse(text) else {
                    Issue.record("expected a hex color for \(text)")
                    continue
                }
                #expect(digits.end - digits.start == text.utf8.dropFirst().count)
            }
        }

        @Test
        func `hex colors of other lengths are refused`() {
            for text in ["#", "#a", "#ab", "#abcde", "#abcdeff", "#aabbccddee"] {
                #expect(throws: W3C.SVG.Types.Color.Parse<ByteSlice>.Error.invalidHex) {
                    try Self.parse(text)
                }
            }
        }

        @Test
        func `out-of-range rgb components are clamped`() throws {
            guard case .rgb(let r, let g, let b) = try Self.parse("rgb(300, 255, 0)") else {
                Issue.record("expected an rgb color")
                return
            }
            #expect(r == 255 && g == 255 && b == 0)
        }

        @Test(arguments: [
            ("rgb(0%, 50%, 120%)", 0, 128, 255), ("rgb(-10%, 45.5%, 0%)", 0, 116, 0), ("rgb(0.8, 127.5, 14.2)", 1, 128, 14),
            ("rgb(0 128 0)", 0, 128, 0),
        ])
        private func `rgb components may be percentages, fractions and separated by space`(
            text: String,
            red: Int,
            green: Int,
            blue: Int
        ) throws {
            guard case .rgb(let r, let g, let b) = try Self.parse(text) else {
                Issue.record("expected an rgb color for \(text)")
                return
            }
            #expect((r, g, b) == (red, green, blue))
        }

        @Test(arguments: ["rgb(0, 127, 0, 0.5)", "rgba(0%, 50%, 0%, 50%)", "rgb(0 127 0 / 50%)"])
        private func `an alpha may follow either name, as a number or a percentage`(text: String) throws {
            guard case .rgba(_, _, _, let alpha) = try Self.parse(text) else {
                Issue.record("expected an rgba color for \(text)")
                return
            }
            #expect(alpha == 0.5)
        }

        @Test(arguments: ["#1a2b3c", "teal"])
        private func `a slice that cannot be read backwards is read`(text: String) throws {
            var input = Collection.Slice.Bounded<UInt8>(Array(text.utf8))
            _ = try W3C.SVG.Types.Color.Parse<Collection.Slice.Bounded<UInt8>>().parse(&input)
            #expect(input.startIndex == input.endIndex)
        }

        @Test
        func `out-of-range alpha is clamped to 0 through 1`() throws {
            guard case .rgba(_, _, _, let high) = try Self.parse("rgba(0, 0, 0, 2.5)") else {
                Issue.record("expected an rgba color")
                return
            }
            #expect(high == 1)
            guard case .rgba(_, _, _, let low) = try Self.parse("rgba(0, 0, 0, -1)") else {
                Issue.record("expected an rgba color")
                return
            }
            #expect(low == 0)
        }

        @Test
        func `currentColor and none are keywords in any case, and any other name is a named colour`() throws {
            for text in ["currentColor", "CURRENTCOLOR"] {
                guard case .currentColor = try Self.parse(text) else {
                    Issue.record("expected currentColor for \(text)")
                    continue
                }
            }
            guard case .none = try Self.parse("None") else {
                Issue.record("expected none")
                return
            }
            for text in ["teal", "nonesuch", "no", "red", "royalblue", "r"] {
                guard case .named(let name) = try Self.parse(text) else {
                    Issue.record("expected a named colour for \(text)")
                    continue
                }
                #expect(name.end - name.start == text.utf8.count)
            }
        }
    }
}

extension `W3C.SVG.Types.Color.Parse Tests` {
    @Suite
    struct `Refused and partly read colors` {
        private typealias Failure = W3C.SVG.Types.Color.Parse<ByteSlice>.Failure

        @Test(arguments: [
            ("", Failure.empty), ("12", .empty), ("rgb", .expectedOpenParen),
            ("rgb 1", .expectedOpenParen), ("rgb(", .expectedNumber), ("rgb(x", .expectedNumber), ("rgb(1", .expectedComma),
            ("rgb(1 2", .expectedComma), ("rgb(1,2,3", .expectedCloseParen), ("rgb(1,2,3 4", .expectedCloseParen),
            ("rgba(1,2,3)", .expectedComma), ("rgba(1,2,3,", .expectedNumber), ("rgba(1,2,3,4", .expectedCloseParen),
            ("rgba(1,2,3,4 5", .expectedCloseParen),
        ])
        private func `a color that breaks off or goes wrong says what was expected`(text: String, error: Failure) {
            #expect(throws: error) {
                var input = ByteSlice(text)
                _ = try W3C.SVG.Types.Color.Parse<ByteSlice>().parse(&input)
            }
        }

        @Test(arguments: [("#abc;", 4), ("rgb (1,2,3);", 11), ("teal;", 4), ("RGB( 1 ,\t2 , 3 );", 16), ("rgba(1 , 2 , 3 , 0.5 );", 22)])
        func `reading stops right after the color`(text: String, end: Int) throws {
            var input = ByteSlice(text)
            _ = try W3C.SVG.Types.Color.Parse<ByteSlice>().parse(&input)
            #expect(input.start == end)
        }
    }
}

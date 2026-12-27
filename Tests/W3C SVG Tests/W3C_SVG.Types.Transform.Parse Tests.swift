import Testing

@testable import W3C_SVG

enum `W3C.SVG.Types.Transform.Parse Tests` {}

extension `W3C.SVG.Types.Transform.Parse Tests` {
    @Suite
    struct `Function names` {
        private static func parse(
            _ text: String
        ) throws(W3C.SVG.Types.Transform.Parse<ByteSlice>.Failure) -> [W3C.SVG.Types.Transform.Parse<ByteSlice>.Function] {
            var input = ByteSlice(text)
            return try W3C.SVG.Types.Transform.Parse<ByteSlice>().parse(&input)
        }

        @Test
        func `every function is recognized by its full name`() throws {
            #expect(
                try Self.parse("translate(1 2) scale(3) rotate(4 5 6) skewX(7) skewY(8) matrix(1 2 3 4 5 6)") == [
                    .translate(tx: 1, ty: 2),
                    .scale(sx: 3, sy: 3),
                    .rotate(angle: 4, cx: 5, cy: 6),
                    .skewX(angle: 7),
                    .skewY(angle: 8),
                    .matrix(a: 1, b: 2, c: 3, d: 4, e: 5, f: 6),
                ]
            )
        }

        @Test
        func `a name that only shares the first letter is not translate`() {
            #expect(throws: W3C.SVG.Types.Transform.Parse<ByteSlice>.Error.expectedFunction) {
                try Self.parse("tomato(1)")
            }
        }

        @Test
        func `a five letter name starting with s is not scale`() {
            #expect(throws: W3C.SVG.Types.Transform.Parse<ByteSlice>.Error.expectedFunction) {
                try Self.parse("sale(2)")
            }
            #expect(throws: W3C.SVG.Types.Transform.Parse<ByteSlice>.Error.expectedFunction) {
                try Self.parse("sxxxx(2)")
            }
        }

        @Test
        func `a name with a matching prefix is refused`() {
            #expect(throws: W3C.SVG.Types.Transform.Parse<ByteSlice>.Error.expectedFunction) {
                try Self.parse("skewXY(2)")
            }
            #expect(throws: W3C.SVG.Types.Transform.Parse<ByteSlice>.Error.expectedFunction) {
                try Self.parse("matrixmatrix(1 2 3 4 5 6)")
            }
        }
    }
}

extension `W3C.SVG.Types.Transform.Parse Tests` {
    @Suite
    struct Arguments {
        private typealias Error = W3C.SVG.Types.Transform.Parse<ByteSlice>.Error

        private static func parse(
            _ text: String
        ) throws(W3C.SVG.Types.Transform.Parse<ByteSlice>.Failure) -> [W3C.SVG.Types.Transform.Parse<ByteSlice>.Function] {
            var input = ByteSlice(text)
            return try W3C.SVG.Types.Transform.Parse<ByteSlice>().parse(&input)
        }

        @Test(arguments: [
            "translate(", "scale(", "rotate(", "skewX(", "skewY(", "matrix(", "matrix(1 2 3 4 5", "matrix(1,",
        ])
        func `text that ends before a needed number is refused`(text: String) {
            #expect(throws: Error.numberError(.expectedDigit)) { try Self.parse(text) }
        }

        @Test(arguments: ["translate()", "scale()", "rotate()", "skewX()", "skewY()", "matrix(1 2 3 4 5)"])
        func `a list without a needed number is refused`(text: String) {
            #expect(throws: Error.numberError(.expectedDigit)) { try Self.parse(text) }
        }

        @Test
        func `each other mistake has its own error`() {
            #expect(throws: Error.expectedFunction) { try Self.parse("tomato") }
            #expect(throws: Error.expectedFunction) { try Self.parse("a(1)") }
            #expect(throws: Error.expectedOpenParen) { try Self.parse("scale") }
            #expect(throws: Error.expectedOpenParen) { try Self.parse("scale 2") }
            #expect(throws: Error.numberError(.expectedDigit)) { try Self.parse("scale(-)") }
        }

        @Test
        func `commas may stand between functions and between numbers, and reading stops at the first other character`() throws {
            #expect(try Self.parse(" scale ( 1 , 2 ) , skewX(3);") == [.scale(sx: 1, sy: 2), .skewX(angle: 3)])
            #expect(try Self.parse("scale(+1-2.5)") == [.scale(sx: 1, sy: -2.5)])
        }

        @Test
        func `numbers left out take the value the standard gives them`() throws {
            #expect(
                try Self.parse("translate(1) scale(2) rotate(3) rotate(3 4)") == [
                    .translate(tx: 1, ty: 0),
                    .scale(sx: 2, sy: 2),
                    .rotate(angle: 3, cx: 0, cy: 0),
                    .rotate(angle: 3, cx: 4, cy: 0),
                ]
            )
        }

        @Test(arguments: ["translate(1", "translate(1 2 3)", "rotate(1,,2)", "rotate(1 2 3 4)", "skewX(1 2)", "matrix(1 2 3 4 5 6 7)"])
        func `anything but a closing parenthesis after the last number is refused`(text: String) {
            #expect(throws: Error.expectedCloseParen) { try Self.parse(text) }
        }
    }
}

import Testing
import W3C_SVG

extension `W3C.SVG.Types.View.Box.Parse Tests` {
    @Suite
    struct `Separators and refused text` {
        typealias Parse = W3C.SVG.Types.View.Box.Parse<ByteSlice>

        @Test(arguments: ["1 2 30 40", " 1,2,30,40", "\t1 , 2\n30\r,40"])
        func `four numbers stand between spaces, commas or both`(text: String) throws {
            var input = ByteSlice(text)
            #expect(try Parse().parse(&input) == .init(minX: 1, minY: 2, width: 30, height: 40))
            #expect(input.start == input.end)
        }

        @Test(arguments: ["", " ", "1", "1 2 ", "1 2 30", "1 2 30,"])
        func `text that ends before the fourth number is refused`(text: String) {
            #expect(throws: Parse.Failure.expectedFourNumbers) {
                var input = ByteSlice(text)
                _ = try Parse().parse(&input)
            }
        }

        @Test(arguments: ["x 2 3 4", "1 x 3 4", "1 2 x 4", "1 2 3 x"])
        func `what is not a number is refused in every place`(text: String) {
            #expect(throws: Parse.Failure.numberError(.expectedDigit)) {
                var input = ByteSlice(text)
                _ = try Parse().parse(&input)
            }
        }

        @Test
        func `a size may be zero and not negative`() throws {
            var empty = ByteSlice("0 0 0 0")
            #expect(try Parse().parse(&empty) == .init(minX: 0, minY: 0, width: 0, height: 0))
            for text in ["0 0 -1 1", "0 0 1 -1"] {
                #expect(throws: Parse.Failure.negativeSize) {
                    var input = ByteSlice(text)
                    _ = try Parse().parse(&input)
                }
            }
        }
    }
}

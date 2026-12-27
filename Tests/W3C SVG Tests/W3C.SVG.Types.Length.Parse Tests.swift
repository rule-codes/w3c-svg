import Testing
import W3C_SVG

@Suite
struct `W3C.SVG.Types.Length.Parse Tests` {
    typealias Parse = W3C.SVG.Types.Length.Parse<ByteSlice>

    @Test
    func `a length is a number with an optional unit in any case`() throws {
        let expected: [(String, Parse.Output)] = [
            ("1.5", .number(1.5)), ("50%", .percentage(50)), ("1px", .px(1)), ("2em", .em(2)), ("3ex", .ex(3)),
            ("4pt", .pt(4)), ("5pc", .pc(5)), ("6mm", .mm(6)), ("7cm", .cm(7)), ("8IN", .in(8)),
        ]
        for (text, length) in expected {
            var input = ByteSlice(text)
            #expect(try Parse().parse(&input) == length)
            #expect(input.start == input.end)
        }
    }

    @Test
    func `what is not a unit is left unread`() throws {
        var input = ByteSlice("10 20")
        #expect(try Parse().parse(&input) == .number(10))
        #expect(input.start == 2)
    }

    @Test
    func `one letter after the number is no unit`() throws {
        var input = ByteSlice("10p")
        #expect(try Parse().parse(&input) == .number(10))
        #expect(input.start == 2)
    }

    @Test
    func `a length without digits is refused`() {
        #expect(throws: Parse.Error.numberError(.expectedDigit)) {
            var input = ByteSlice("px")
            _ = try Parse().parse(&input)
        }
    }
}

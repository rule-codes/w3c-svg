import Testing

@testable import W3C_SVG

enum `W3C.SVG.Whitespace Tests` {}

extension `W3C.SVG.Whitespace Tests` {
    @Suite
    struct `Every parser skips each space character` {
        static let spaces = ["\t", "\n", "\u{0C}", "\r", " ", "\r\n"]

        @Test(arguments: spaces)
        func `around the arguments of an rgb color`(space: String) throws {
            var input = ByteSlice("rgb(\(space)1\(space),\(space)2\(space),\(space)3\(space))")
            guard case .rgb(let r, let g, let b) = try W3C.SVG.Types.Color.Parse<ByteSlice>().parse(&input) else {
                Issue.record("not an rgb color")
                return
            }
            #expect([r, g, b] == [1, 2, 3])
        }

        @Test(arguments: spaces)
        func `around the arguments of a transform`(space: String) throws {
            var input = ByteSlice("translate(\(space)1\(space)2\(space))")
            var plain = ByteSlice("translate(1 2)")
            let parse = W3C.SVG.Types.Transform.Parse<ByteSlice>()
            #expect(try parse.parse(&input) == parse.parse(&plain))
        }

        @Test(arguments: spaces)
        func `between the numbers of a view box`(space: String) throws {
            var input = ByteSlice("\(space)1\(space)2\(space),\(space)30\(space)40")
            #expect(try W3C.SVG.Types.View.Box.Parse<ByteSlice>().parse(&input) == .init(minX: 1, minY: 2, width: 30, height: 40))
        }

        @Test(arguments: spaces)
        func `between the commands and numbers of path data`(space: String) throws {
            let commands = try W3C.SVG.Paths.Path.Parser.parseToCommands("\(space)M\(space)0\(space)0\(space)L\(space)10\(space)10\(space)")
            #expect(commands == (try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 L 10 10")))
        }
    }
}

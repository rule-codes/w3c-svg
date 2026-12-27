import Testing
@testable import W3C_SVG

enum `W3C.SVG.Paths.Path.Parser Tests` {}

extension `W3C.SVG.Paths.Path.Parser Tests` {
    @Suite
    struct `Errors in path data` {
        @Test
        func `well-formed path data parses completely`() throws {
            let commands = try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 L 10 10 H 20 V 30 Z")
            #expect(commands.count == 5)
        }

        @Test
        func `empty path data has no commands`() throws {
            #expect(try W3C.SVG.Paths.Path.Parser.parseToCommands("  ").isEmpty)
        }

        @Test
        func `an unreadable token throws its offset`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 14)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 L 10 10 x 5")
            }
        }

        @Test
        func `an unknown command letter throws its offset`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 6)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 X 5 5")
            }
        }

        @Test
        func `an incomplete coordinate pair throws the offset of the pair`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 14)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 L 10 10 20")
            }
        }

        @Test
        func `a command without arguments throws`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 7)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 L")
            }
        }

        @Test
        func `path data must start with a moveto`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 0)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("L 10 10")
            }
        }

        @Test
        func `non-ASCII numerals are not digits`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 2)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M ٣ 0")
            }
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 9)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 H 1٣")
            }
        }

        @Test
        func `a lone sign or dot is not a number`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 6)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 - 1")
            }
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 2)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M . 0")
            }
        }

        @Test
        func `an exponent marker without digits is not part of the number`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 5)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 1e")
            }
        }

        @Test
        func `a path element keeps the geometry before the first error`() {
            let path = W3C.SVG.Paths.Path(d: "M 0 0 L 10 10 x 5")
            #expect(path.geometry.subpaths.count == 1)
            #expect(path.geometry.subpaths.first?.segments.count == 1)
            #expect(path.d == "M 0 0 L 10 10 x 5")
        }
    }
}

extension `W3C.SVG.Paths.Path.Parser Tests` {
    @Suite
    struct `Curves and arcs in path data` {
        private static func written(_ pathData: String) throws -> String {
            W3C.SVG.Paths.Path.Serializer.serialize(try W3C.SVG.Paths.Path.Parser.parse(pathData))
        }

        @Test
        func `curves are read and written back, relative ones from the current point`() throws {
            #expect(try Self.written("M 10 10 C 20 20 30 20 40 10") == "M10,10 C20,20 30,20 40,10")
            #expect(try Self.written("M 10 10 c 10 10 20 10 30 0") == "M10,10 C20,20 30,20 40,10")
            #expect(try Self.written("M 10 10 Q 20 20 30 10") == "M10,10 Q20,20 30,10")
            #expect(try Self.written("M 10 10 q 10 10 20 0") == "M10,10 Q20,20 30,10")
        }

        @Test
        func `a smooth curve reflects the control point of a curve of its own degree`() throws {
            #expect(try Self.written("M 0 0 C 0 10 10 10 10 0 S 20 -10 20 0") == "M0,0 C0,10 10,10 10,0 C10,-10 20,-10 20,0")
            #expect(try Self.written("M 0 0 Q 5 10 10 0 T 20 0 T 30 0") == "M0,0 Q5,10 10,0 Q15,-10 20,0 Q25,10 30,0")
        }

        @Test
        func `a smooth curve after any other command starts at the current point`() throws {
            #expect(try Self.written("M 0 0 Q 5 10 10 0 S 20 10 20 0") == "M0,0 Q5,10 10,0 C10,0 20,10 20,0")
            #expect(try Self.written("M 0 0 C 0 10 10 10 10 0 T 20 0") == "M0,0 C0,10 10,10 10,0 Q10,0 20,0")
            #expect(try Self.written("M 0 0 L 10 0 T 20 0") == "M0,0 L10,0 Q10,0 20,0")
        }

        @Test
        func `an arc keeps its radii, rotation, flags and end point`() throws {
            let commands = try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 a 20 10 30 1 0 15 5")
            guard case .arc(let arc) = try #require(commands.last) else {
                Issue.record("expected an arc, got \(commands)")
                return
            }
            #expect(arc.rx == 20)
            #expect(arc.ry == 10)
            #expect(arc.xAxisRotation == 30)
            #expect(arc.largeArcFlag)
            #expect(arc.sweepFlag == false)
            #expect(arc.end == .init(x: 15, y: 5))
        }

        @Test
        func `an arc is written as an arc to the same end point`() throws {
            let path = try W3C.SVG.Paths.Path.Parser.parse("M 0 0 A 10 10 0 0 1 10 10")
            let rewritten = W3C.SVG.Paths.Path.Serializer.serialize(path)
            guard case .arc(let arc) = try #require(try W3C.SVG.Paths.Path.Parser.parseToCommands(rewritten).last) else {
                Issue.record("expected an arc in \(rewritten)")
                return
            }
            #expect(abs(arc.rx - 10) < 1e-9)
            #expect(abs(arc.ry - 10) < 1e-9)
            #expect(arc.largeArcFlag == false)
            #expect(arc.sweepFlag)
            #expect(abs(arc.end.x.underlying - 10) < 1e-9)
            #expect(abs(arc.end.y.underlying - 10) < 1e-9)
        }

        @Test
        func `an arc flag other than 0 or 1 is refused`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 8)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 A 10 10 0 2 1 10 10")
            }
        }

        @Test
        func `an exponent may carry a sign`() throws {
            #expect(try Self.written("M 25e-1 1E+1 L 0 0") == "M2.5,10 L0,0")
        }

        @Test
        func `new geometry replaces the path data a path was read from`() throws {
            var path = W3C.SVG.Paths.Path(d: "M 0 0 L 10 10")
            path.geometry = try W3C.SVG.Paths.Path.Parser.parse("M 1 1 L 2 2")
            #expect(path.d == "M1,1 L2,2")
        }
    }
}

extension `W3C.SVG.Paths.Path.Parser Tests` {
    @Suite
    struct `Lines, numbers and what is written` {
        private typealias Geometry = W3C.SVG.SVGGeometry

        private static func written(_ pathData: String) throws -> String {
            W3C.SVG.Paths.Path.Serializer.serialize(try W3C.SVG.Paths.Path.Parser.parse(pathData))
        }

        private static func written(_ segment: Geometry.Path.Segment) -> String {
            W3C.SVG.Paths.Path.Serializer.serialize(
                Geometry.Path(subpaths: [.init(start: .init(x: 1, y: 0), segments: [segment], isClosed: false)])
            )
        }

        @Test
        func `horizontal and vertical lines keep the other coordinate`() throws {
            #expect(try Self.written("M 1 2 H 5 V 6") == "M1,2 L5,2 L5,6")
            #expect(try Self.written("M 1 2 h 5 v 6") == "M1,2 L6,2 L6,8")
        }

        @Test
        func `more pairs after a moveto are lines`() throws {
            #expect(try Self.written("M 1 2 3 4 5 6") == "M1,2 L3,4 L5,6")
            #expect(try Self.written("m 1 2 3 4") == "M1,2 L4,6")
        }

        @Test
        func `a closed subpath is followed by the next one, from its start`() throws {
            #expect(try Self.written("M 1 2 L 3 4 Z l 1 1 M 7 8 L 9 9") == "M1,2 L3,4 Z M1,2 L2,3 M7,8 L9,9")
        }

        @Test
        func `numbers may touch and may leave out a digit before or after the point`() throws {
            #expect(try Self.written("M.5.25L-1-2+3,4.") == "M0.5,0.25 L-1,-2 L3,4")
        }

        @Test
        func `an exponent sign without digits is not part of the number`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 5)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 1e-")
            }
        }

        @Test
        func `path data that ends before an arc flag is refused`() {
            #expect(throws: W3C.SVG.Paths.Path.Parser.Error(offset: 8)) {
                try W3C.SVG.Paths.Path.Parser.parseToCommands("M 0 0 A 1 1 0")
            }
        }

        @Test
        func `an arc of more than half a turn is written with the large flag, against the clock without the sweep flag`() throws {
            let large = try #require(try W3C.SVG.Paths.Path.Parser.parseToCommands(try Self.written("M 0 0 A 10 10 0 1 0 10 10")).last)
            guard case .arc(let arc) = large else {
                Issue.record("expected an arc, got \(large)")
                return
            }
            #expect(arc.largeArcFlag)
            #expect(arc.sweepFlag == false)
        }

        @Test
        func `numbers too large for the geometry do not stop the program`() throws {
            for value in ["1e999", "-1e999", "1e308", "1e-320"] {
                let path = try W3C.SVG.Paths.Path.Parser.parse("M0 0A\(value) \(value) \(value) 1 0 \(value) 1L\(value) \(value)")
                #expect(W3C.SVG.Paths.Path.Serializer.serialize(path).hasPrefix("M0,0 "))
            }
        }

        @Test
        func `a curve of each degree is written with its own letter, and a single point with none`() {
            #expect(Self.written(.bezier(.init(point: .init(x: 1, y: 0)))) == "M1,0 ")
            #expect(Self.written(.bezier(.init(start: .init(x: 1, y: 0), end: .init(x: 2, y: 3)))) == "M1,0 L2,3")
        }

        @Test
        func `a circular arc is written as one curve for each quarter turn`() throws {
            let arc = try #require(Geometry.Arc(center: .init(x: 0, y: 0), radius: 1, start: .init(_unchecked: 0), end: .init(_unchecked: .pi)))
            let written = Self.written(.arc(arc))
            #expect(written.split(separator: "C", omittingEmptySubsequences: false).map { $0.last == " " } == [true, true, false])
            #expect(written.contains("  ") == false)
            let commands = try W3C.SVG.Paths.Path.Parser.parseToCommands(written)
            #expect(commands.count == 3)
            guard case .cubicBezier(let first) = commands[1], case .cubicBezier(let second) = commands[2] else {
                Issue.record("expected two cubic curves, got \(commands)")
                return
            }
            #expect(abs(first.end.x.underlying) < 1e-9 && abs(first.end.y.underlying - 1) < 1e-9)
            #expect(abs(second.end.x.underlying + 1) < 1e-9 && abs(second.end.y.underlying) < 1e-9)
        }

        @Test
        func `a path without data or geometry has no path data`() {
            #expect(W3C.SVG.Paths.Path().d == nil)
        }
    }
}

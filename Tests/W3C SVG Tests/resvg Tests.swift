#if os(macOS) || os(Linux) || os(Windows)
    import Byte
    import Collection
    import File_System
    import File_System_Test_Support
    import Process
    import Standard_Library_Extensions_Test_Support
    import Testing
    import W3C_SVG
    import W3C_XML

    @Suite(.hang)
    struct `resvg Tests` {
        @Test(.hang)
        func `every value of the resvg test files is read, or differs for its listed reason`() throws {
            let documents = try Self.documents()
            var values: [Value] = []
            var unread: [String] = []
            for document in documents {
                do throws(W3C.XML.Parse.Error) {
                    Self.collect(try W3C.XML.Document(document.bytes).root, into: &values)
                } catch {
                    unread.append(document.name)
                }
            }
            var differing: [String: String] = [:]
            for value in values {
                if let difference = Self.difference(value) { differing["\(value.kind) \(value.text)"] = difference }
            }
            let listed = Self.differences.flatMap(\.values)
            #expect(differing.filter { !listed.contains($0.key) } == [:])
            #expect(listed.filter { differing[$0] == nil } == [])
            #expect(listed.count == 70)
            #expect(documents.count == 1879)
            #expect(unread.sorted() == Self.unread.flatMap(\.files).sorted())
            #expect(values.count == 28466)
            #expect(values.filter { Self.difference($0) != nil }.count == 157)
        }
    }

    extension `resvg Tests` {
        enum Kind: String {
            case path, length, color, transform, viewBox
        }

        struct Value {
            let kind: Kind

            let text: String
        }

        struct Source {
            let name: String

            let bytes: [UInt8]
        }

        struct Unfetched: Swift.Error {
            let command: String

            let said: String
        }

        static let repository = "https://github.com/linebender/resvg"

        static let commit = "fd65c748413112487075f0dd7b5c38146c118aaa"

        static let files = ":(glob)crates/resvg/tests/**/*.svg"

        static let differences: [(reason: String, values: [String])] = [
            (
                "the path data is broken on purpose: no moveto, a command cut short, a stray character, or an arc flag that is not 0 or 1",
                [
                    "path M 100 100 h 25 a25 25 0 6 0 -25 25 z", "path M 100 100 h 25 a 25 25 0 1 7 -25 -25 z",
                    "path M 100 100 h -25 a 25 25 0 1 -1 25 25 z", "path M 100 100 h -25 a 25 25 0 -1 0 25 -25 z",
                    "path M 100 100 h -25 a 25 2501 025 -25 z", "path M 30 40 L 110 160 L 150",
                    "path M 30 40 L 110 160 L 150#80", "path A 5 5 0 0 1 50 50",
                ]
            ),
            (
                "the value is broken on purpose",
                [
                    "length invalid", "length 44mmx", "color #", "color #aaz", "color #qqq", "color qwe13212",
                    "transform qwe", "transform invalid",
                ]
            ),
            (
                "a keyword of the property, not a length",
                [
                    "length auto", "length none", "length normal", "length inherit", "length medium", "length small",
                    "length large", "length smaller", "length larger", "length x-small", "length x-large",
                    "length xx-small", "length xx-large", "length xxx-large",
                ]
            ),
            (
                "a CSS keyword of the transform property, not a transform list",
                [
                    "transform none"
                ]
            ),
            (
                "a paint keyword, not a colour: `Painting.Paint` has the case",
                [
                    "color context-fill", "color context-stroke",
                ]
            ),
            (
                "an ICC colour of SVG 1.1, which SVG 2 dropped: the sRGB colour before it is read",
                [
                    "color red icc-color(acmecmyk, 0.11, 0.48, 0.83, 0.00)",
                    "color green icc-color(acmecmyk, 0.11, 0.48, 0.83, 0.00)",
                ]
            ),
            (
                "hsl() and hsla() are not read yet: https://github.com/rule-codes/Issues/issues/388",
                [
                    "color hsl(120, 100%, 25%)", "color hsl(120, 100%, 25%, 0.5)", "color hsl(120, 200%, 25%)",
                    "color hsl(360, 100%, 25%)", "color hsl(999, 100%, 25%)", "color hsla(120, 100%, 25%, 0.5)",
                    "color hsla(120, 100%, 75%, 0.5)", "color hsla(225, 100%, 50%, 0.75)",
                    "color hsla(60, 100%, 50%, 0.5)",
                ]
            ),
            (
                "a unit of CSS Values that `Types.Length` does not have yet: https://github.com/rule-codes/Issues/issues/387",
                [
                    "length 1ch", "length 9ch", "length 1ic", "length 90ic", "length 1lh", "length 100lh",
                    "length 1rlh", "length 100rlh", "length 1rem", "length 4.3rem", "length 5cap", "length 20cap",
                    "length 30Q", "length 150Q", "length 5vw", "length 30vw", "length 5vh", "length 30vh",
                    "length 5vi", "length 30vi", "length 5vb", "length 30vb", "length 5vmin", "length 30vmin",
                    "length 5vmax", "length 30vmax",
                ]
            ),
        ]

        static let unread: [(reason: String, files: [String])] = [
            (
                "the XML parser refuses a prefix of the root inside an entity: https://github.com/rule-codes/Issues/issues/389",
                ["crates/resvg/tests/tests/structure/svg/elements-via-ENTITY-reference-3.svg"]
            ),
            (
                "the file is in Windows-1251, and XML asks a reader only for UTF-8 and UTF-16",
                ["crates/resvg/tests/tests/structure/svg/not-UTF-8-encoding.svg"]
            ),
        ]

        static let lengths: Set<String> = [
            "x", "y", "width", "height", "cx", "cy", "r", "rx", "ry", "x1", "y1", "x2", "y2", "fx", "fy", "fr", "dx", "dy",
            "refX", "refY", "markerWidth", "markerHeight", "stroke-width", "stroke-dashoffset", "stroke-dasharray", "font-size",
            "letter-spacing", "word-spacing", "startOffset", "textLength",
        ]

        static let colors: Set<String> = ["fill", "stroke", "stop-color", "flood-color", "lighting-color", "color"]

        static let transforms: Set<String> = ["transform", "gradientTransform", "patternTransform"]

        static func documents() throws -> [Source] {
            try File.Directory.temporary { directory throws in
                let clone = directory.path.string
                try git(["init", "--quiet", clone])
                try git(["-C", clone, "fetch", "--quiet", "--depth", "1", repository, commit])
                try git(["-C", clone, "-c", "core.autocrlf=false", "checkout", "--quiet", "FETCH_HEAD", "--", files])
                let listing = try git(["-C", clone, "ls-files", "--", files])
                return try String(decoding: listing, as: UTF8.self).split(separator: "\n").map { name throws in
                    let bytes = try File.System.Read.Full.bytes(at: try File.Path(validating: clone + "/" + name))
                    return Source(name: String(name), bytes: bytes.map(\.bitPattern))
                }
            }
        }

        @discardableResult
        static func git(_ arguments: [String]) throws -> [UInt8] {
            let output = try Process.Spawn.run(
                Process.Spawn.Configuration(
                    executable: "git",
                    arguments: arguments,
                    stdout: .pipe,
                    stderr: .pipe,
                    timeout: .seconds(300)
                )
            )
            guard output.succeeded else { throw Unfetched(command: arguments.joined(separator: " "), said: output.error) }
            return output.stdout ?? []
        }

        static func collect(_ element: W3C.XML.Element, into values: inout [Value]) {
            for attribute in element.attributes {
                if attribute.name.qualified == "style" {
                    for declaration in attribute.value.split(separator: ";") {
                        let parts = declaration.split(separator: ":", maxSplits: 1)
                        guard parts.count == 2 else { continue }
                        add(trimmed(parts[0]), trimmed(parts[1]), into: &values)
                    }
                } else {
                    add(attribute.name.qualified, attribute.value, into: &values)
                }
            }
            for child in element.children {
                collect(child, into: &values)
            }
        }

        static func trimmed(_ text: some StringProtocol) -> String {
            String(text.drop(while: \.isWhitespace).reversed().drop(while: \.isWhitespace).reversed())
        }

        static func add(_ name: String, _ value: String, into values: inout [Value]) {
            if name == "d" {
                values.append(Value(kind: .path, text: value))
            } else if name == "viewBox" {
                values.append(Value(kind: .viewBox, text: value))
            } else if transforms.contains(name) {
                values.append(Value(kind: .transform, text: value))
            } else if lengths.contains(name) {
                for item in value.split(whereSeparator: { $0.isWhitespace || $0 == "," }) {
                    values.append(Value(kind: .length, text: String(item)))
                }
            } else if colors.contains(name) {
                var color = trimmed(value)
                if color.hasPrefix("url(") {
                    color = trimmed(color.drop { $0 != ")" }.dropFirst())
                }
                if !color.isEmpty { values.append(Value(kind: .color, text: color)) }
            }
        }

        static func difference(_ value: Value) -> String? {
            var input = Collection.Slice.Bounded<UInt8>(Array(value.text.utf8))
            switch value.kind {
            case .path:
                do throws(W3C.SVG.Paths.Path.Parser.Error) {
                    _ = try W3C.SVG.Paths.Path.Parser.parseToCommands(value.text)
                    return nil
                } catch {
                    return "refused"
                }

            case .length:
                do throws(W3C.SVG.Types.Length.Parse<Collection.Slice.Bounded<UInt8>>.Failure) {
                    _ = try W3C.SVG.Types.Length.Parse<Collection.Slice.Bounded<UInt8>>().parse(&input)
                } catch {
                    return "refused"
                }

            case .color:
                do throws(W3C.SVG.Types.Color.Parse<Collection.Slice.Bounded<UInt8>>.Failure) {
                    _ = try W3C.SVG.Types.Color.Parse<Collection.Slice.Bounded<UInt8>>().parse(&input)
                } catch {
                    return "refused"
                }

            case .transform:
                do throws(W3C.SVG.Types.Transform.Parse<Collection.Slice.Bounded<UInt8>>.Failure) {
                    _ = try W3C.SVG.Types.Transform.Parse<Collection.Slice.Bounded<UInt8>>().parse(&input)
                } catch {
                    return "refused"
                }

            case .viewBox:
                do throws(W3C.SVG.Types.View.Box.Parse<Collection.Slice.Bounded<UInt8>>.Failure) {
                    _ = try W3C.SVG.Types.View.Box.Parse<Collection.Slice.Bounded<UInt8>>().parse(&input)
                } catch {
                    return "refused"
                }
            }
            while input.startIndex < input.endIndex, [0x20, 0x09, 0x0A, 0x0C, 0x0D].contains(input[input.startIndex]) {
                input = input[input.index(after: input.startIndex)...]
            }
            if input.startIndex < input.endIndex { return "read in part" }
            if value.kind == .color { return nil }
            for number in numbers(in: value.text) {
                var digits = Collection.Slice.Bounded<UInt8>(Array(number.utf8))
                do throws(W3C.SVG.Parse.Number<Collection.Slice.Bounded<UInt8>>.Failure) {
                    let read = try W3C.SVG.Parse.Number<Collection.Slice.Bounded<UInt8>>().parse(&digits)
                    if read != Double(number) { return "\(number) read as \(read)" }
                } catch {
                    return "\(number) refused"
                }
            }
            return nil
        }

        static func numbers(in text: String) -> [String] {
            let bytes = Array(text.utf8)
            var found: [String] = []
            var index = 0
            func digit(_ position: Int) -> Bool { position < bytes.count && (0x30...0x39).contains(bytes[position]) }
            func sign(_ position: Int) -> Bool { position < bytes.count && (bytes[position] == 0x2B || bytes[position] == 0x2D) }
            while index < bytes.count {
                var end = sign(index) ? index + 1 : index
                guard digit(end) || (end < bytes.count && bytes[end] == 0x2E && digit(end + 1)) else {
                    index += 1
                    continue
                }
                while digit(end) { end += 1 }
                if end < bytes.count && bytes[end] == 0x2E {
                    end += 1
                    while digit(end) { end += 1 }
                }
                if end < bytes.count && (bytes[end] | 0x20) == 0x65 {
                    let exponent = sign(end + 1) ? end + 2 : end + 1
                    if digit(exponent) {
                        end = exponent
                        while digit(end) { end += 1 }
                    }
                }
                found.append(String(decoding: bytes[index..<end], as: UTF8.self))
                index = end
            }
            return found
        }
    }
#endif

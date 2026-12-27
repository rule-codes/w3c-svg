#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Collection
    import Testing
    import W3C_SVG

    extension Allocations {
        @Test
        func `W3C.SVG.Parse.Number.parse(_:) reads a number`() {
            let source = Collection.Slice.Bounded<UInt8>(Array("-12.5e3".utf8))
            Self.record("W3C.SVG.Parse.Number.parse(_:)", expected: 0) {
                var input = source
                do throws(W3C.SVG.Parse.Number<Collection.Slice.Bounded<UInt8>>.Failure) {
                    Benchmark.consume(try W3C.SVG.Parse.Number<Collection.Slice.Bounded<UInt8>>().parse(&input))
                } catch {}
            }
        }

        @Test
        func `W3C.SVG.Types.Transform.Parse.parse(_:) reads one function`() {
            let source = Collection.Slice.Bounded<UInt8>(Array("rotate(1 2 3)".utf8))
            // CEILING: the parser keeps the list of functions it returns, and the name of the function it reads.
            Self.record("W3C.SVG.Types.Transform.Parse.parse(_:)", expected: 2) {
                var input = source
                do throws(W3C.SVG.Types.Transform.Parse<Collection.Slice.Bounded<UInt8>>.Failure) {
                    Benchmark.consume(try W3C.SVG.Types.Transform.Parse<Collection.Slice.Bounded<UInt8>>().parse(&input))
                } catch {}
            }
        }

        @Test
        func `W3C.SVG.Paths.Path.Serializer.serialize(_:) writes an arc`() throws {
            let path = try W3C.SVG.Paths.Path.Parser.parse("M0 0A2 1 0 0 1 2 1")
            // CEILING: the text of the path grows twice while the arc is written.
            Self.record("W3C.SVG.Paths.Path.Serializer.serialize(_:)", expected: 2) {
                Benchmark.consume(W3C.SVG.Paths.Path.Serializer.serialize(path))
            }
        }
    }
#endif

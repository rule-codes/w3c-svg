#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_SVG

    extension Allocations {
        @Test
        func `W3C.SVG.2.Animation.Splines.description formats the four numbers of a spline`() {
            let splines = W3C.SVG.`2`.Animation.Splines([.init(0.5, 0.25, 0.75, 1.5)])
            // CEILING: Formatter.Number makes seven allocations for each of the four numbers; the text grows once.
            Self.record("W3C.SVG.`2`.Animation.Splines.description", expected: 29) { Benchmark.consume(splines.description) }
        }

        @Test
        func `W3C.SVG.2.Animation.Times.description formats one number`() {
            let times = W3C.SVG.`2`.Animation.Times([1.5])
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Animation.Times.description", expected: 7) { Benchmark.consume(times.description) }
        }

        @Test
        func `W3C.SVG.2.Filters.NumberOptionalNumber.description formats one number`() {
            let number = W3C.SVG.`2`.Filters.NumberOptionalNumber(1.5)
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Filters.NumberOptionalNumber.description", expected: 7) { Benchmark.consume(number.description) }
        }

        @Test
        func `W3C.SVG.2.Paint.Stop.Offset.description formats one number`() {
            let offset = W3C.SVG.`2`.Paint.Stop.Offset(1.5)
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Paint.Stop.Offset.description", expected: 7) { Benchmark.consume(offset.description) }
        }

        @Test
        func `W3C.SVG.2.Types.Length.description formats one number`() {
            let length = W3C.SVG.`2`.Types.Length.number(1.5)
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Types.Length.description", expected: 7) { Benchmark.consume(length.description) }
        }

        @Test
        func `W3C.SVG.2.Types.NumberList.description formats one number`() {
            let list = W3C.SVG.`2`.Types.NumberList([1.5])
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Types.NumberList.description", expected: 7) { Benchmark.consume(list.description) }
        }

        @Test
        func `W3C.SVG.2.Types.Opacity.description formats one number`() {
            let opacity = W3C.SVG.`2`.Types.Opacity(1.5)
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Types.Opacity.description", expected: 7) { Benchmark.consume(opacity.description) }
        }

        @Test
        func `W3C.SVG.2.Types.Transform.description formats one number`() {
            let transform = W3C.SVG.`2`.Types.Transform.scale(x: 1.5)
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Types.Transform.description", expected: 7) { Benchmark.consume(transform.description) }
        }

        @Test
        func `W3C.SVG.2.Types.Transform.List.description formats one transform`() {
            let list = W3C.SVG.`2`.Types.Transform.List([.scale(x: 1.5)])
            // CEILING: Formatter.Number makes seven allocations to write a number such as 1.5.
            Self.record("W3C.SVG.`2`.Types.Transform.List.description", expected: 7) { Benchmark.consume(list.description) }
        }

        @Test
        func `W3C.SVG.2.Paths.Path.Parser.parse(_:) keeps the commands of the path`() {
            // CEILING: the parser keeps the list of commands of the path and grows it as it reads them.
            Self.record("W3C.SVG.`2`.Paths.Path.Parser.parse(_:)", expected: 3) {
                do throws(W3C.SVG.`2`.Paths.Path.Parser.Error) {
                    Benchmark.consume(try W3C.SVG.`2`.Paths.Path.Parser.parse("M0 0L1 1"))
                } catch {}
            }
        }
    }
#endif

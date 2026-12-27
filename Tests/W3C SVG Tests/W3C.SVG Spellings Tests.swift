import Testing
import W3C_SVG

enum `W3C.SVG Spellings Tests` {}

extension `W3C.SVG Spellings Tests` {
    @Suite
    struct `Every value is written as the standard spells it` {
        @Test
        func `lengths with each unit`() {
            let lengths: [W3C.SVG.Types.Length] = [
                .number(1), .percentage(2), .px(3), .em(4), .ex(5), .pt(6), .pc(7), .mm(8), .cm(9), .in(1.5),
            ]
            #expect(lengths.map(\.description) == ["1", "2%", "3px", "4em", "5ex", "6pt", "7pc", "8mm", "9cm", "1.5in"])
        }

        @Test
        func `colors`() {
            let colors: [W3C.SVG.Types.Color] = [
                .named("teal"), .hex("a1b2c3"), .rgb(r: 1, g: 2, b: 3), .rgba(r: 1, g: 2, b: 3, a: 0.5), .currentColor, .none,
            ]
            #expect(colors.map(\.description) == ["teal", "#a1b2c3", "rgb(1, 2, 3)", "rgba(1, 2, 3, 0.5)", "currentColor", "none"])
        }

        @Test
        func `paints`() {
            let paints: [W3C.SVG.Painting.Paint] = [
                .none, .hex("abc"), .server(id: "a"), .server(id: "a", fallback: .named("red")), .contextFill, .contextStroke,
            ]
            #expect(paints.map(\.description) == ["none", "#abc", "url(#a)", "url(#a) red", "context-fill", "context-stroke"])
        }

        @Test
        func `transforms`() {
            let transforms: [W3C.SVG.Types.Transform] = [
                .translate(x: 1, y: 2), .rotate(angle: 3), .rotate(angle: 3, cx: 4, cy: 5), .scale(x: 6), .scale(x: 6, y: 7),
                .skewX(angle: 8), .skewY(angle: 9), .matrix(a: 1, b: 2, c: 3, d: 4, e: 5, f: 6),
            ]
            #expect(
                transforms.map(\.description) == [
                    "translate(1 2)", "rotate(3)", "rotate(3 4 5)", "scale(6)", "scale(6 7)", "skewX(8)", "skewY(9)", "matrix(1 2 3 4 5 6)",
                ]
            )
        }

        @Test
        func `filter inputs`() {
            let inputs: [W3C.SVG.Filters.Input] = [
                .sourceGraphic, .sourceAlpha, .backgroundImage, .backgroundAlpha, .fillPaint, .strokePaint, .result("blur"),
            ]
            #expect(
                inputs.map(\.description) == [
                    "SourceGraphic", "SourceAlpha", "BackgroundImage", "BackgroundAlpha", "FillPaint", "StrokePaint", "blur",
                ]
            )
        }

        @Test
        func `animation values`() {
            let durations: [W3C.SVG.Animation.Duration] = [.seconds(1.5), .milliseconds(250), .media, .indefinite]
            #expect(durations.map(\.description) == ["1.5s", "250ms", "media", "indefinite"])
            let rotations: [W3C.SVG.Animation.Motion.Rotate] = [.auto, .autoReverse, .angle(45)]
            #expect(rotations.map(\.description) == ["auto", "auto-reverse", "45"])
            let counts: [W3C.SVG.Animation.RepeatCount] = [.count(2.5), .indefinite]
            #expect(counts.map(\.description) == ["2.5", "indefinite"])
            let splines = W3C.SVG.Animation.Splines([.init(0, 0.25, 0.5, 1), .init(1, 0.5, 0.25, 0)])
            #expect(splines.description == "0 0.25 0.5 1;1 0.5 0.25 0")
        }

        @Test
        func `fonts and spacing`() {
            let families: [W3C.SVG.Text.Font.Family] = [
                .serif, .sansSerif, .monospace, .cursive, .fantasy, .systemUI, .named("Inter"), .named("Fira's Code"), .named("serif"),
            ]
            #expect(
                families.map(\.description) == [
                    "serif", "sans-serif", "monospace", "cursive", "fantasy", "system-ui", "Inter", "'Fira\\'s Code'", "'serif'",
                ]
            )
            let sizes: [W3C.SVG.Text.Font.Size] = [
                .length(.em(2)), .xxSmall, .xSmall, .small, .medium, .large, .xLarge, .xxLarge, .xxxLarge, .larger, .smaller,
            ]
            #expect(
                sizes.map(\.description) == [
                    "2em", "xx-small", "x-small", "small", "medium", "large", "x-large", "xx-large", "xxx-large", "larger", "smaller",
                ]
            )
            let weights: [W3C.SVG.Text.Font.Weight] = [
                .normal, .bold, .bolder, .lighter, .number(550), .number(0), .number(2000),
            ]
            #expect(weights.map(\.description) == ["normal", "bold", "bolder", "lighter", "550", "1", "1000"])
            let spacings: [W3C.SVG.Text.Spacing] = [.normal, .length(.px(2))]
            #expect(spacings.map(\.description) == ["normal", "2px"])
        }
    }
}

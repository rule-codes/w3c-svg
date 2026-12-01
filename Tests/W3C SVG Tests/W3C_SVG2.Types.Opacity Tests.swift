import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.2.Types.Opacity Tests` {
    typealias Opacity = W3C.SVG.`2`.Types.Opacity

    func written(_ opacity: Opacity?) -> String? { opacity?.description }

    @Test
    func `an opacity is a number from 0 to 1, given as a literal or a percentage`() {
        #expect(written(0.5) == "0.5")
        #expect(written(1) == "1")
        #expect(written(.percentage(25)) == "0.25")
        #expect(written(nil) == nil)
    }

    @Test
    func `an opacity outside 0 to 1 is clamped`() {
        #expect(Opacity(1.5).value == 1)
        #expect(Opacity(-0.2).value == 0)
        #expect(Opacity.percentage(150).value == 1)
    }

    @Test
    func `a stop offset is a number or a percentage, clamped to 0 through 1`() {
        typealias Offset = W3C.SVG.`2`.Paint.Stop.Offset
        let stop = W3C.SVG.`2`.Paint.Stop(offset: .percentage(50), stopColor: .named("red"), stopOpacity: 0.8)
        #expect(stop.offset?.description == "0.5")
        #expect(stop.stopColor?.description == "red")
        #expect(stop.stopOpacity?.description == "0.8")
        #expect(Offset(2).value == 1)
    }
}

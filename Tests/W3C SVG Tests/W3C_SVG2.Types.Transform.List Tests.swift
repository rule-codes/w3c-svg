import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.2.Types.Transform.List Tests` {
    typealias List = W3C.SVG.`2`.Types.Transform.List

    func written(_ list: List?) -> String? { list?.description }

    @Test
    func `a transform list is written as its functions in order, separated by spaces`() {
        #expect(written([.translate(x: 10, y: 20), .rotate(angle: 45)]) == "translate(10 20) rotate(45)")
        #expect(written([.scale(x: 2)]) == "scale(2)")
        #expect(written([.rotate(angle: 30, cx: 5, cy: 6), .skewX(angle: 10)]) == "rotate(30 5 6) skewX(10)")
        #expect(written([])?.isEmpty == true)
    }

    @Test
    func `a gradient takes a transform list and lengths with units`() {
        let gradient = W3C.SVG.`2`.Paint.Gradient.Linear(
            x1: .percentage(0),
            x2: .percentage(100),
            gradientTransform: [.rotate(angle: 90)]
        )
        #expect(gradient.x1?.description == "0%")
        #expect(gradient.x2?.description == "100%")
        #expect(gradient.gradientTransform?.description == "rotate(90)")
    }
}

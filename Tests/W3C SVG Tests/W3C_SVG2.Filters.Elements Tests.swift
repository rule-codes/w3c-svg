import IETF_RFC_3987
import Testing
import W3C_SVG

@Suite
struct `W3C.SVG.2.Filters.Elements Tests` {
    typealias Filters = W3C.SVG.`2`.Filters

    @Test
    func `a filter keeps its region and its units apart`() {
        let filter = Filters.Filter(
            id: "soft",
            x: .percentage(-10),
            y: .percentage(-20),
            width: .percentage(120),
            height: .percentage(140),
            filterUnits: .userSpaceOnUse,
            primitiveUnits: .objectBoundingBox
        )
        #expect(filter.id == "soft")
        #expect(filter.x == .percentage(-10))
        #expect(filter.y == .percentage(-20))
        #expect(filter.width == .percentage(120))
        #expect(filter.height == .percentage(140))
        #expect(filter.filterUnits == .userSpaceOnUse)
        #expect(filter.primitiveUnits == .objectBoundingBox)
    }

    @Test
    func `primitives with two inputs keep in and in2 in order`() {
        let blend = Filters.Blend(in: .sourceGraphic, in2: "back", mode: .multiply, result: "blended")
        #expect(blend.in == .sourceGraphic)
        #expect(blend.in2 == .result("back"))
        #expect(blend.mode == .multiply)
        #expect(blend.result == "blended")

        let composite = Filters.Composite(
            in: .sourceAlpha,
            in2: "back",
            operator: .arithmetic,
            k1: 1,
            k2: 2,
            k3: 3,
            k4: 4,
            result: "composed"
        )
        #expect(composite.in == .sourceAlpha)
        #expect(composite.in2 == .result("back"))
        #expect(composite.operator == .arithmetic)
        #expect([composite.k1, composite.k2, composite.k3, composite.k4] == [1, 2, 3, 4])
        #expect(composite.result == "composed")

        let displacement = Filters.DisplacementMap(
            in: .sourceGraphic,
            in2: "noise",
            scale: 20,
            xChannelSelector: .r,
            yChannelSelector: .g,
            result: "displaced"
        )
        #expect(displacement.in == .sourceGraphic)
        #expect(displacement.in2 == .result("noise"))
        #expect(displacement.scale == 20)
        #expect(displacement.xChannelSelector == .r)
        #expect(displacement.yChannelSelector == .g)
        #expect(displacement.result == "displaced")
    }

    @Test
    func `colour primitives keep their values`() {
        let matrix = Filters.Color.Matrix(in: .sourceGraphic, type: .saturate, values: [0.5], result: "grey")
        #expect(matrix.in == .sourceGraphic)
        #expect(matrix.type == .saturate)
        #expect(matrix.values?.description == "0.5")
        #expect(matrix.result == "grey")

        let transfer = Filters.ComponentTransfer(in: .sourceAlpha, result: "curved")
        #expect(transfer.in == .sourceAlpha)
        #expect(transfer.result == "curved")

        let function = Filters.FuncG(
            type: .gamma,
            tableValues: [0, 1],
            slope: 2,
            intercept: 3,
            amplitude: 4,
            exponent: 5,
            offset: 6
        )
        #expect(function.type == .gamma)
        #expect(function.tableValues?.values == [0, 1])
        #expect(function.slope == 2)
        #expect(function.intercept == 3)
        #expect(function.amplitude == 4)
        #expect(function.exponent == 5)
        #expect(function.offset == 6)

        let flood = Filters.Flood(floodColor: .named("teal"), floodOpacity: 0.5, result: "flood")
        #expect(flood.floodColor == .named("teal"))
        #expect(flood.floodOpacity == 0.5)
        #expect(flood.result == "flood")
    }

    @Test
    func `a convolution keeps its kernel, target and edge handling`() {
        let convolution = Filters.ConvolveMatrix(
            in: .sourceGraphic,
            order: 3,
            kernelMatrix: [0, -1, 0, -1, 5, -1, 0, -1, 0],
            divisor: 2,
            bias: 0.25,
            targetX: 1,
            targetY: 2,
            edgeMode: .wrap,
            preserveAlpha: true,
            result: "sharp"
        )
        #expect(convolution.in == .sourceGraphic)
        #expect(convolution.order?.description == "3")
        #expect(convolution.kernelMatrix?.description == "0 -1 0 -1 5 -1 0 -1 0")
        #expect(convolution.divisor == 2)
        #expect(convolution.bias == 0.25)
        #expect(convolution.targetX == 1)
        #expect(convolution.targetY == 2)
        #expect(convolution.edgeMode == .wrap)
        #expect(convolution.preserveAlpha == true)
        #expect(convolution.result == "sharp")
    }

    @Test
    func `lighting primitives and light sources keep each number under its own name`() {
        let diffuse = Filters.DiffuseLighting(in: .sourceAlpha, surfaceScale: 2, diffuseConstant: 3, result: "lit")
        #expect(diffuse.in == .sourceAlpha)
        #expect(diffuse.surfaceScale == 2)
        #expect(diffuse.diffuseConstant == 3)
        #expect(diffuse.result == "lit")

        let specular = Filters.SpecularLighting(
            in: .sourceAlpha,
            surfaceScale: 2,
            specularConstant: 3,
            specularExponent: 4,
            result: "shine"
        )
        #expect(specular.in == .sourceAlpha)
        #expect(specular.surfaceScale == 2)
        #expect(specular.specularConstant == 3)
        #expect(specular.specularExponent == 4)
        #expect(specular.result == "shine")

        let distant = Filters.DistantLight(azimuth: 45, elevation: 60)
        #expect(distant.azimuth == 45)
        #expect(distant.elevation == 60)

        let point = Filters.PointLight(x: 1, y: 2, z: 3)
        #expect([point.x, point.y, point.z] == [1, 2, 3])

        let spot = Filters.SpotLight(
            x: 1,
            y: 2,
            z: 3,
            pointsAtX: 4,
            pointsAtY: 5,
            pointsAtZ: 6,
            specularExponent: 7,
            limitingConeAngle: 8
        )
        #expect([spot.x, spot.y, spot.z] == [1, 2, 3])
        #expect([spot.pointsAtX, spot.pointsAtY, spot.pointsAtZ] == [4, 5, 6])
        #expect(spot.specularExponent == 7)
        #expect(spot.limitingConeAngle == 8)
    }

    @Test
    func `blur, shadow, offset and morphology keep their distances`() {
        let blur = Filters.GaussianBlur(in: .sourceAlpha, stdDeviation: 1.5, edgeMode: .duplicate, result: "blur")
        #expect(blur.in == .sourceAlpha)
        #expect(blur.stdDeviation?.description == "1.5")
        #expect(blur.edgeMode == .duplicate)
        #expect(blur.result == "blur")

        let shadow = Filters.DropShadow(
            in: .sourceGraphic,
            dx: 1,
            dy: 2,
            stdDeviation: 3,
            floodColor: .named("black"),
            floodOpacity: 0.25,
            result: "shadow"
        )
        #expect(shadow.in == .sourceGraphic)
        #expect(shadow.dx == 1)
        #expect(shadow.dy == 2)
        #expect(shadow.stdDeviation?.description == "3")
        #expect(shadow.floodColor == .named("black"))
        #expect(shadow.floodOpacity == 0.25)
        #expect(shadow.result == "shadow")

        let offset = Filters.Offset(in: "blur", dx: 4, dy: 5, result: "moved")
        #expect(offset.in == .result("blur"))
        #expect(offset.dx == 4)
        #expect(offset.dy == 5)
        #expect(offset.result == "moved")

        let morphology = Filters.Morphology(in: .sourceAlpha, operator: .dilate, radius: .init(2, 3), result: "thick")
        #expect(morphology.in == .sourceAlpha)
        #expect(morphology.operator == .dilate)
        #expect(morphology.radius?.description == "2 3")
        #expect(morphology.result == "thick")
    }

    @Test
    func `image, merge, tile and turbulence keep their attributes`() throws {
        let image = Filters.Image(
            href: try IETF.RFC.`3987`.IRI.Reference("#leaf"),
            preserveAspectRatio: .xMidYMidSlice,
            result: "leaf"
        )
        #expect(image.href?.value == "#leaf")
        #expect(image.preserveAspectRatio == .xMidYMidSlice)
        #expect(image.result == "leaf")

        #expect(Filters.Merge(result: "merged").result == "merged")
        #expect(Filters.MergeNode(in: "leaf").in == .result("leaf"))

        let tile = Filters.Tile(in: "leaf", result: "tiled")
        #expect(tile.in == .result("leaf"))
        #expect(tile.result == "tiled")

        let turbulence = Filters.Turbulence(
            baseFrequency: 0.05,
            numOctaves: 2,
            seed: 7,
            stitchTiles: .stitch,
            type: .fractalNoise,
            result: "noise"
        )
        #expect(turbulence.baseFrequency?.description == "0.05")
        #expect(turbulence.numOctaves == 2)
        #expect(turbulence.seed == 7)
        #expect(turbulence.stitchTiles == .stitch)
        #expect(turbulence.type == .fractalNoise)
        #expect(turbulence.result == "noise")
    }
}

public import Parser
public import W3C

extension W3C.SVG.`2`.Types.Transform {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parse<Input: Collection.Slice.`Protocol`>: Sendable
    where Input: Sendable, Input.Element == UInt8 {
        @inlinable
        public init() {}
    }
}

extension W3C.SVG.`2`.Types.Transform.Parse {
    public typealias Error = __W3CSVG2TypesTransformParseError

    public typealias Output = [Function]

}

extension W3C.SVG.`2`.Types.Transform.Parse: Parsing {

    public typealias Failure = W3C.SVG.`2`.Types.Transform.Parse<Input>.Error

    @inlinable
    public func parse(_ input: inout Input) throws(Failure) -> Output {
        var functions: [Function] = []
        functions.reserveCapacity(Self._closeParenCount(in: input))

        while true {
            Self._skipWS(&input)
            guard input.startIndex < input.endIndex else { break }

            let byte = input[input.startIndex]

            let lower = byte | 0x20
            guard lower >= 0x61 && lower <= 0x7A else { break }

            let fn = try Self._parseFunction(&input)
            functions.append(fn)

            Self._skipWS(&input)
            if input.startIndex < input.endIndex && input[input.startIndex] == 0x2C {
                input = input[input.index(after: input.startIndex)...]
            }
        }

        return functions
    }

    @inlinable
    package static func _parseFunction(_ input: inout Input) throws(Failure) -> Function {

        var name: [UInt8] = []
        name.reserveCapacity(10)
        while input.startIndex < input.endIndex {
            let byte = input[input.startIndex] | 0x20
            guard byte >= 0x61 && byte <= 0x7A else { break }
            if name.count <= 9 { name.append(byte) }
            input = input[input.index(after: input.startIndex)...]
        }

        let isKnown =
            name.elementsEqual("matrix".utf8) || name.elementsEqual("translate".utf8)
            || name.elementsEqual("scale".utf8) || name.elementsEqual("rotate".utf8)
            || name.elementsEqual("skewx".utf8) || name.elementsEqual("skewy".utf8)
        guard isKnown else { throw .expectedFunction }

        Self._skipWS(&input)

        guard input.startIndex < input.endIndex,
            input[input.startIndex] == 0x28
        else {
            throw .expectedOpenParen
        }
        input = input[input.index(after: input.startIndex)...]

        let result: Function

        if name.elementsEqual("translate".utf8) {
            let args = try Self._parseArgs(&input, minimum: 1, maximum: 2)
            result = .translate(tx: args[0], ty: args.count > 1 ? args[1] : 0)
        } else if name.elementsEqual("rotate".utf8) {
            let args = try Self._parseArgs(&input, minimum: 1, maximum: 3)
            result = .rotate(
                angle: args[0],
                cx: args.count > 1 ? args[1] : 0,
                cy: args.count > 2 ? args[2] : 0
            )
        } else if name.elementsEqual("scale".utf8) {
            let args = try Self._parseArgs(&input, minimum: 1, maximum: 2)
            result = .scale(sx: args[0], sy: args.count > 1 ? args[1] : args[0])
        } else if name.elementsEqual("skewx".utf8) {
            let args = try Self._parseArgs(&input, minimum: 1, maximum: 1)
            result = .skewX(angle: args[0])
        } else if name.elementsEqual("skewy".utf8) {
            let args = try Self._parseArgs(&input, minimum: 1, maximum: 1)
            result = .skewY(angle: args[0])
        } else if name.elementsEqual("matrix".utf8) {
            let args = try Self._parseArgs(&input, minimum: 6, maximum: 6)
            result = .matrix(
                a: args[0],
                b: args[1],
                c: args[2],
                d: args[3],
                e: args[4],
                f: args[5]
            )
        } else {
            throw .expectedFunction
        }

        Self._skipWS(&input)
        guard input.startIndex < input.endIndex,
            input[input.startIndex] == 0x29
        else {
            throw .expectedCloseParen
        }
        input = input[input.index(after: input.startIndex)...]

        return result
    }

    @inlinable
    package static func _parseArgs(
        _ input: inout Input,
        minimum: Int,
        maximum: Int
    ) throws(Failure) -> [Double] {
        var args: [Double] = []
        args.reserveCapacity(maximum)

        for i in 0..<maximum {
            Self._skipWSAndComma(&input)

            guard input.startIndex < input.endIndex else { break }
            let byte = input[input.startIndex]
            let isStart =
                (byte >= 0x30 && byte <= 0x39)
                || byte == 0x2D || byte == 0x2B || byte == 0x2E
            guard isStart else {
                if i >= minimum { break }
                throw .numberError(.expectedDigit)
            }

            let value: Double
            do throws(W3C.SVG.`2`.Parse.Number<Input>.Failure) {
                value = try W3C.SVG.`2`.Parse.Number<Input>().parse(&input)
            } catch {
                throw .numberError(error)
            }
            args.append(value)
        }

        return args
    }

    @inlinable
    package static func _closeParenCount(in input: Input) -> Int {
        var count = 0
        var index = input.startIndex
        while index < input.endIndex {
            if input[index] == 0x29 { count += 1 }
            index = input.index(after: index)
        }
        return count
    }

    @inlinable
    package static func _skipWS(_ input: inout Input) {
        while input.startIndex < input.endIndex {
            let byte = input[input.startIndex]
            guard byte == 0x20 || byte == 0x09 || byte == 0x0D || byte == 0x0A else { break }
            input = input[input.index(after: input.startIndex)...]
        }
    }

    @inlinable
    package static func _skipWSAndComma(_ input: inout Input) {
        Self._skipWS(&input)
        if input.startIndex < input.endIndex && input[input.startIndex] == 0x2C {
            input = input[input.index(after: input.startIndex)...]
        }
        Self._skipWS(&input)
    }
}

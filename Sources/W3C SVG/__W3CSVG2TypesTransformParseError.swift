import Parser

public enum __W3CSVG2TypesTransformParseError: Swift::Error, Sendable, Equatable {
    case expectedFunction
    case expectedOpenParen
    case expectedCloseParen
    case numberError(__W3CSVG2ParseNumberError)
}

@available(*, deprecated, renamed: "__W3CSVG2TypesTransformParseError")
public typealias __W3C_SVG2TypesTransformParseError = __W3CSVG2TypesTransformParseError

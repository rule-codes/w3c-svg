import Parser

@frozen public enum __W3CSVG2TypesTransformParseError: Swift::Error, Sendable, Equatable {
    case expectedFunction
    case expectedOpenParen
    case expectedCloseParen
    case numberError(__W3CSVG2ParseNumberError)
}

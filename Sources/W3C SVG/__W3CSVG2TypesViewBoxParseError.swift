import Parser

// UNFROZEN: an error; cases and details will be added
public enum __W3CSVG2TypesViewBoxParseError: Swift::Error, Sendable, Equatable {
    case numberError(__W3CSVG2ParseNumberError)
    case expectedFourNumbers
    case negativeSize
}

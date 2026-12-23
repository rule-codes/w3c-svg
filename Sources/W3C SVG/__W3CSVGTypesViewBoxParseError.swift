import Parser

// UNFROZEN: an error; cases and details will be added
public enum __W3CSVGTypesViewBoxParseError: Swift::Error, Sendable, Equatable {
    case numberError(__W3CSVGParseNumberError)
    case expectedFourNumbers
    case negativeSize
}

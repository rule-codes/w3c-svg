import Parser

// UNFROZEN: an error; cases and details will be added
public enum __W3CSVG2TypesColorParseError: Swift::Error, Sendable, Equatable {
    case empty
    case invalidHex
    case expectedOpenParen
    case expectedNumber
    case expectedComma
    case expectedCloseParen
}

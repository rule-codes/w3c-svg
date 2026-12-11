import Parser

@frozen public enum __W3CSVG2TypesColorParseError: Swift::Error, Sendable, Equatable {
    case empty
    case invalidHex
    case expectedOpenParen
    case expectedNumber
    case expectedComma
    case expectedCloseParen
}

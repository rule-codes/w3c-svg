import Parser

public enum __W3CSVG2TypesColorParseError: Swift::Error, Sendable, Equatable {
    case empty
    case invalidHex
    case expectedOpenParen
    case expectedNumber
    case expectedComma
    case expectedCloseParen
}

@available(*, deprecated, renamed: "__W3CSVG2TypesColorParseError")
public typealias __W3C_SVG2TypesColorParseError = __W3CSVG2TypesColorParseError

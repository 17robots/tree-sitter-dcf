import XCTest
import SwiftTreeSitter
import TreeSitterDcf

final class TreeSitterDcfTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_dcf())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading Dcf grammar")
    }
}

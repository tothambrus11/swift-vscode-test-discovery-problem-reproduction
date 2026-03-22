import Foundation
import XCTest

final class CompilerTests: XCTestCase {

  struct TestDescription {
    let root: URL

    init(_ path: String) {
      self.root = URL(fileURLWithPath: path)
    }
  }

  func positive(_ input: TestDescription) throws {
    XCTAssertTrue(FileManager.default.fileExists(atPath: input.root.path))
    let contents = try String(contentsOf: input.root, encoding: .utf8)
    XCTAssertFalse(contents.isEmpty)
  }

  func negative(_ input: TestDescription) throws {
    XCTAssertTrue(FileManager.default.fileExists(atPath: input.root.path))
    let contents = try String(contentsOf: input.root, encoding: .utf8)
    XCTAssertTrue(contents.contains("error"))
  }

}

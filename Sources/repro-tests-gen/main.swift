import Foundation

private enum CommandError: Error, CustomStringConvertible {
  case missingOutputPath

  var description: String {
    switch self {
    case .missingOutputPath:
      return "missing required -o <output-swift-file> argument"
    }
  }
}

private func parseOutputPath() throws -> URL {
  let args = Array(CommandLine.arguments.dropFirst())
  var i = 0
  while i < args.count {
    if args[i] == "-o" {
      guard i + 1 < args.count else { throw CommandError.missingOutputPath }
      return URL(fileURLWithPath: args[i + 1])
    }
    i += 1
  }
  throw CommandError.missingOutputPath
}

private func rootDirectory() -> URL {
  URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()
    .deletingLastPathComponent()
    .deletingLastPathComponent()
    .appending(components: "Tests", "CompilerTests")
}

private func testCaseIdentifier(_ url: URL) -> String {
  url.deletingPathExtension().lastPathComponent
    .replacingOccurrences(of: "-", with: "_")
}

private func fixtureURLs(in dir: URL) throws -> [URL] {
  let urls = try FileManager.default.contentsOfDirectory(
    at: dir,
    includingPropertiesForKeys: nil,
    options: .skipsHiddenFiles)

  return urls.filter { $0.pathExtension == "txt" }
}

private func generateSwiftSource(output: URL, root: URL) throws {
  let negativeRoot = root.appending(component: "negative", directoryHint: .isDirectory)
  let positiveRoot = root.appending(component: "positive", directoryHint: .isDirectory)

  var result = "extension CompilerTests {\n"

  for u in try fixtureURLs(in: negativeRoot) {
    let i = testCaseIdentifier(u)
    result += "\n    func test_negative_\(i)() throws {\n      try negative(.init(\"\(u.path())\"))\n    }\n"
  }

  for u in try fixtureURLs(in: positiveRoot) {
    let i = testCaseIdentifier(u)
    result += "\n    func test_positive_\(i)() throws {\n      try positive(.init(\"\(u.path())\"))\n    }\n"
  }

  result.append("\n}\n")

  try result.write(to: output, atomically: true, encoding: .utf8)
}

do {
  let output = try parseOutputPath()
  let root = rootDirectory()
  try generateSwiftSource(output: output, root: root)
} catch {
  let message: String
  if let e = error as? CommandError {
    message = e.description
  } else {
    message = String(describing: error)
  }

  FileHandle.standardError.write(Data((message + "\n").utf8))
  exit(1)
}

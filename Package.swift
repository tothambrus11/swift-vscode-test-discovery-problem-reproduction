// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "CompilerTestsRepro",
  products: [],
  targets: [
    .executableTarget(
      name: "repro-tests-gen"),

    .testTarget(
      name: "CompilerTests",
      dependencies: [],
      exclude: ["negative", "positive", "README.md"],
      plugins: ["CompilerTestsPlugin"]),

    .plugin(
      name: "CompilerTestsPlugin",
      capability: .buildTool(),
      dependencies: [
        .target(name: "repro-tests-gen")
      ]),
  ])

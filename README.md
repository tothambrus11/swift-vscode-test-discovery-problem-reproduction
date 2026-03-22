# Compiler tests repro

This package mirrors how `hylo-new` generates `CompilerTests` cases.

- The `CompilerTests` test target **excludes** the `negative/` and `positive/` fixture directories.
- A `.buildTool` SPM plugin (`CompilerTestsPlugin`) runs `repro-tests-gen` during the build.
- The generator scans `Tests/CompilerTests/{negative,positive}` and produces an extension file named
  `CompilerTests+GeneratedTests.swift` into SPM's plugin work directory.

## Running from the CLI

From this directory:

    swift test

## VS Code repro

1. Open this folder as the workspace root in VS Code.
2. Ensure the Swift extension is enabled.
3. Look at the Testing sidebar and check whether the generated `test_negative_*` / `test_positive_*`
   methods are discovered. Even if they are discovered, they might be marked with a Skipped status.
![Discovered but skipped](./discovered-but-skipped.png)
![Not discovered](./not-discovered.png)

Expected (after fix):
![Expected](./after-fix.png)

Note: you may need to reload the window or clean the build folder after updating the plugin to see the changes.
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.6.0] - 2026-12-27

Supports features for Koja 0.22.

### Added

- Syntax highlighting, auto-indent, and `%` matching for the `def` keyword, which declares a function in Koja 0.22.
- `%` jumps between `rescue` and the `end` that closes its handler in Koja 0.22.

### Fixed

- A block that opens and closes on one line, such as `fn x -> x + 1 end`, no longer indents the next line.

## [0.5.2] - 2026-12-16

### Changed

- The `:` after a typed name (`name: String`) is now plain text.

### Fixed

- The ternary `?` and `:` highlight as operators.
- The type after a typed name (`name: String`, `user: User`) highlights as a type.

## [0.5.1] - 2026-12-01

### Fixed

- Enum variants and type names with underscores (`HTTP1_1Required`, `ErrorCode.HTTP1_1Required`) highlight as types.
- ALL_CAPS type declarations (`struct URI`, `enum ISO8601`), struct literals (`URI{}`), enum variants (`HTTP1_0`, `HTTP1_1`, `HTTP2`), and qualified variants (`Version.HTTP1_1`) highlight as types. Declared and bare constants (`const Duration.ZERO`, `MAX_SIZE`) stay constants.

## [0.5.0] - 2026-09-21

Supports features for Koja 0.19.

### Added

- Highlighting, indentation, and `%` matching for `test "description"` blocks, and highlighting for the `assert` statement.
- Highlighting for function and constant aliases (`alias JSON.decode`). The package head is a qualifier, not a type or constant.
- `compiler/kojatest.vim`. `:compiler kojatest` makes `:make` run `koja test` and puts each failed assertion, `fail`, and crash in the quickfix list at its line. Skips and the summary are left out.

### Fixed

- `:make` fills the quickfix list again. The compiler prints one-line diagnostics when its output is not a terminal, and the `errorformat` still expected the multi-line form. `makeprg` now asks for `--diagnostics short` and the `errorformat` reads `file:line:col: error: message`, with warnings and notes typed the same way.

### Removed

- Highlighting, indentation, and `%` matching for `unless`, removed from the language in Koja 0.19. Write `if not cond` instead.

## [0.4.0] - 2026-09-12

### Added

- Highlighting for named function references (`&name/arity`).

## [0.3.0] - 2026-08-09

### Added

- Highlighting for the error channel keywords `try`, `fail`, and `rescue` and the `!` separator in `! E` signatures.
- Highlighting, indentation, and `%` matching for `builtin` declarations.

## [0.2.0] - 2026-07-10

### Added

- Auto-indent recognizes `priv` before any block-opening declaration (`priv struct`, `priv enum`, and friends).

### Fixed

- Auto-indent works again. The block-opener and dedent patterns used `\>` inside very-magic regexes, which matches a literal `>` instead of a word boundary, so no line ever indented.

## [0.1.0] - 2026-06-27

Initial release.

[0.5.2]: https://github.com/koja-lang/vim-koja/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/koja-lang/vim-koja/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/koja-lang/vim-koja/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/koja-lang/vim-koja/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/koja-lang/vim-koja/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/koja-lang/vim-koja/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/koja-lang/vim-koja/releases/tag/v0.1.0

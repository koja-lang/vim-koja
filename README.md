# vim-koja

[![CI](https://github.com/koja-lang/vim-koja/actions/workflows/ci.yml/badge.svg)](https://github.com/koja-lang/vim-koja/actions/workflows/ci.yml)
[![GitHub Release](https://img.shields.io/github/v/release/koja-lang/vim-koja)](https://github.com/koja-lang/vim-koja/releases)
[![Last Updated](https://img.shields.io/github/last-commit/koja-lang/vim-koja.svg)](https://github.com/koja-lang/vim-koja/commits/main)

A Vim and Neovim plugin for the [Koja programming language](https://github.com/koja-lang/koja). It provides syntax highlighting, indentation, and `:make` integration with the `koja` compiler.

## Features

- Filetype detection for `.koja` and `.kojs`.
- Syntax highlighting (keywords, types, strings with interpolation, numbers, annotations, comments).
- Auto-indentation for block openers (`fn`, `test`, `if`, `match`, `for`, and others) with dedent on `end`, `else`, `after`, and `when`.
- `matchit` support to jump between block delimiters (`fn` and `end`, `test` and `end`, `if`, `else`, and `end`) with `%`.
- `:make` runs `koja check` and loads parsed errors and warnings into the quickfix list.
- `:compiler kojatest` switches `:make` to `koja test`, so each failed assertion, `fail`, and crash lands in the quickfix list at its line.

This plugin covers syntax and editing only. For language-server features, pair it with `koja-lsp` through your LSP client (see [below](#language-server-optional)).

## Requirements

- Vim or Neovim.
- The `koja` compiler on your `$PATH` for `:make`. Installing Koja with [asdf](https://github.com/koja-lang/asdf-koja) provides it. Otherwise, see the [installation guide](https://github.com/koja-lang/koja/blob/main/INSTALLING.md).

## Installation

With [vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'koja-lang/vim-koja'
```

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{ "koja-lang/vim-koja" }
```

To install as a native package without a plugin manager:

```sh
# Vim
git clone https://github.com/koja-lang/vim-koja ~/.vim/pack/plugins/start/vim-koja
# Neovim
git clone https://github.com/koja-lang/vim-koja ~/.config/nvim/pack/plugins/start/vim-koja
```

## Language server (optional)

This plugin handles syntax and indentation only. For diagnostics, completion, and go-to-definition, run `koja-lsp` (installed with the `koja` compiler) through an LSP client. Use Neovim built-in LSP, [coc.nvim](https://github.com/neoclide/coc.nvim), or [vim-lsp](https://github.com/prabirshrestha/vim-lsp). The server communicates over stdio and treats the directory with `koja.toml` as the project root.

## Contributing

The repository root uses the standard Vim runtimepath layout:

- `ftdetect/koja.vim` maps `*.koja` and `*.kojs` to the `koja` filetype.
- `ftplugin/koja.vim` sets buffer-local options (indent width, comments, `matchit` pairs) and selects the `koja` compiler.
- `syntax/koja.vim` defines highlighting rules.
- `indent/koja.vim` implements `indentexpr` auto-indentation.
- `compiler/koja.vim` sets `makeprg` and `errorformat` for `:make` using `koja check`.
- `compiler/kojatest.vim` sets `makeprg` and `errorformat` for `koja test` when selected with `:compiler kojatest`.

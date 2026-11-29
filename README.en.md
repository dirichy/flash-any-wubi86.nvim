# Wubi 86 for flash-any.nvim

[简体中文](README.md)

Search Chinese text using Wubi 86 codes. Use it with
[flash-any.nvim](https://github.com/dirichy/flash-any.nvim/tree/main).

![Search and jump](https://github.com/dirichy/flash-any-wubi86.nvim/releases/download/demos/table.gif)

[HD MP4](https://github.com/dirichy/flash-any-wubi86.nvim/releases/download/demos/table.mp4)

## Install

Requires Neovim 0.11+ and a C compiler. The C module builds automatically. This package is prepared locally;
its remote repository and demo assets have not been published. Use a local dependency
until publication, then replace it with "dirichy/flash-any-wubi86.nvim".
Add this to your lazy.nvim configuration:

```lua
{
  "dirichy/flash-any.nvim",
  branch = "main",
  version = false,
  dependencies = { "folke/flash.nvim", { dir = "/path/to/flash-any-wubi86.nvim" } },
  build = "lua/flash-any/compiler.lua",
  opts = { sources = { "wubi86" } },
  keys = {
    { "s", mode = { "n", "x", "o" }, function() require("flash-any").jump() end },
  },
}
```

`build` compiles ahead of time during installation and updates. It is optional;
setup still compiles automatically when needed.

## Use

1. Press `s` and enter a character's code.
2. Choose a displayed label to jump there.
3. Keep typing to match a longer phrase, mixing codes and ordinary ASCII text.

Type `khk` to find “中”, or `khkyygy with flash` to find “中文 with flash”. Ordinary ASCII text can also be searched directly.

## More

- [flash-any configuration](https://github.com/dirichy/flash-any.nvim/blob/main/README.md)
- [Updating the table and recording demos](docs/maintenance.md)

## License

Code: [MIT](LICENSE). Data sources and upstream terms: [THIRD_PARTY.md](THIRD_PARTY.md).

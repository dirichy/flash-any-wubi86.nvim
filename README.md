# flash-any.nvim Wubi 86

[English](README.en.md)

配合 [flash-any.nvim](https://github.com/dirichy/flash-any.nvim/tree/main)，
用五笔 86 编码搜索中文。

![搜索跳转](https://github.com/dirichy/flash-any-wubi86.nvim/releases/download/demos/table.gif)

[高清 MP4](https://github.com/dirichy/flash-any-wubi86.nvim/releases/download/demos/table.mp4)

## 安装

需要 Neovim 0.11+ 和 C 编译器，C 模块自动编译。本包目前仅在本地整理，远程仓库与演示附件尚未发布。
先使用本地依赖；发布后可将其替换为 "dirichy/flash-any-wubi86.nvim"。在 lazy.nvim 配置中添加：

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

`build` 用于安装和更新时提前编译，可省略；setup 仍会按需自动编译。

## 使用

1. 按 `s`，输入要找的字的编码。
2. 按屏幕上显示的标签跳转。
3. 继续输入可以匹配更长的文本，编码与普通 ASCII 可以混输。

输入 `khk` 找“中”，输入 `khkyygy with flash` 找“中文 with flash”。搜索 ASCII 时直接输入原文。

## 更多

- [flash-any 配置说明](https://github.com/dirichy/flash-any.nvim/blob/main/README.zh-CN.md)
- [更新码表与录制演示](docs/maintenance.md)

## 许可

项目代码采用 [MIT](LICENSE)，数据来源和上游条款见 [THIRD_PARTY.md](THIRD_PARTY.md)。

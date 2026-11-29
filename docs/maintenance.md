# Maintaining a code-table package / 维护码表包

This document is for contributors; installing and using the package does not require
editing its dictionary or recording a demo.
本文面向维护者；普通用户无需修改码表或安装录制工具。

## Package layout / 包结构

Copy the templates to these locations, then replace dirichy/flash-any-wubi86.nvim and wubi86:
复制模板到以下位置，再替换 dirichy/flash-any-wubi86.nvim 和 wubi86：

| Template / 模板 | Package path / 包内路径 |
| --- | --- |
| source.lua | lua/flash-any/sources/wubi86.lua |
| table.tsv (or your complete table / 或完整码表) | lua/flash-any/tables/wubi86.tsv |
| table-demo.lua | demo.lua |
| table-demo.yml | .github/workflows/demo.yml |
| README.md / README.zh-CN.md | Same names / 同名文件 |
| maintenance.md | docs/maintenance.md |

Use the same wubi86 name in the factory filename, its codetable field, the README's
sources list, and demo.lua's file path. The workflow reads demo.lua without overriding
its dictionary or matcher. Set the mode in both the factory and demo.lua if changing
from full_code. Source-specific options belong in the factory; plain tables need no
additional loading code. Verify data provenance and licenses before publication.
工厂文件名、codetable、README 的 sources、demo.lua 的码表路径使用同一 wubi86 名称。
工作流只读取 demo.lua，不再重复覆盖码表和匹配模式；修改模式时同步工厂与 demo.lua。
专有配置留在各 source 工厂；纯码表无需额外加载逻辑。发布前核实数据来源与许可。

The source module returns `{ version = 1, build = function(opts) ... end }`. Bump the version in
`lua/flash-any/sources/wubi86.lua` whenever bundled data or build behavior changes:
the core uses it to invalidate dictionary caches instead of scanning package files.
Restart Neovim after updating the module; use `require("flash-any").rebuild()` to
force a rebuild after manual dictionary edits.
source 模块返回包含 `version = 1` 和 `build(opts)` 的表。修改内置码表或构建行为时，
同步递增版本号；核心据此使缓存失效，不再扫描包内文件。更新模块后重启 Neovim；
手工改表后可调用 `require("flash-any").rebuild()` 强制重建。

## Dictionary / 码表

The default TSV format is one grapheme, a Tab, and one code per row. Repeat rows for
multiple codes; commas in codes are literal. Other formats, column order, converters,
and optional weights are documented in [source configuration](https://github.com/dirichy/flash-any.nvim/blob/main/docs/sources.md).
默认 TSV 每行是字素、Tab、编码；多编码重复写行，逗号原样保留。
其他文件格式、列顺序、编码转换及可选权重见上述 source 文档。

Record the upstream source and license in THIRD_PARTY.md when updating the dictionary.
更新时在 THIRD_PARTY.md 中记录上游来源与许可。

## Demo / 演示

Copy flash-any's [workflow template](https://github.com/dirichy/flash-any.nvim/blob/main/demos/templates/table-demo.yml)
to .github/workflows/demo.yml and its commented [Lua config](https://github.com/dirichy/flash-any.nvim/blob/main/demos/templates/table-demo.lua)
to demo.lua. Set the dictionary path and familiar target text, edit both narration
comments, and use `config: demo.lua` in the workflow. Optional `sample` loads your own
short sample file. Codes come from the table automatically.
复制上述工作流模板和带注释的 Lua 配置，填写码表路径、熟悉的目标文字、两段旁白；
工作流用 `config: demo.lua` 指向配置。可用 `sample` 指定简短样本文件，编码自动从码表推导。

The workflow reference and flash-any-ref both follow main. For reproducible
recordings, pin both to the same tested, published core commit. Local core edits
do not update remote refs; after a core update, start a new manual workflow run.
工作流引用与 flash-any-ref 默认均跟随 main；需要复现时，同时固定到已测试且已发布的
同一核心提交。本地核心修改不会更新远端引用；核心更新后请手动发起新的工作流运行。

Push to main to record automatically, or run the workflow manually. After verification,
the caller workflow replaces the GIF, MP4, cover and reports in the dedicated `demos`
prerelease. README links use stable release asset URLs; generated media is never
committed. Only the publishing job needs contents:write. Outdated runs skip publication
when main has changed. Authenticated downloads verify the published assets, including
for private repositories. Artifacts remain available for diagnosis.
推送 main 自动录制，也可手动运行。验证成功后，调用工作流替换独立 `demos` prerelease
中的 GIF、MP4、封面与报告。README 引用固定附件地址，生成媒体不提交到 Git。
仅发布任务需要 contents:write；main 已变化时跳过旧录制。发布后使用认证下载核对附件，
也适用于私有仓库。artifact 同时保留用于排查问题。

For local commands, dependencies, font coverage and playback checks, see the
[recording guide](https://github.com/dirichy/flash-any.nvim/blob/main/demos/README.md).
本地命令、录制依赖、字体覆盖与回放验证见上述录制说明。

## Package-specific maintenance / 本包维护

Run the compatibility check against a local core checkout:
使用本地最新核心验证完整码表构建、混输、标点和配置覆盖：

```sh
nvim --clean -l tests/compat.lua /path/to/flash-any.nvim
```

Regenerate the dictionary from its upstream Rime file:
从上游 Rime 文件重新生成码表：

```sh
python scripts/build.py wubi86.dict.yaml lua/flash-any/tables/wubi86.tsv
```

Python is required only for regeneration, not source installation. The complete TSV
is read during binary builds; there is no separate common-character cache.
Python 仅用于更新码表，不是 source 安装依赖。完整 TSV 在生成二进制时读取，不另存常用字缓存。

Regeneration includes punctuation in the same TSV. File/data overrides must provide their own mappings.
生成器将标点一并写入 TSV；file/data 覆盖时由覆盖表自行提供标点。

-- Run from this package: nvim --clean -l tests/compat.lua /path/to/flash-any.nvim
local core = assert(arg[1], "pass the flash-any.nvim checkout path")
vim.opt.runtimepath:prepend(core)
vim.opt.runtimepath:prepend(vim.uv.cwd())

local source_module = require("flash-any.factory").load("wubi86")
assert(
	type(source_module.version) == "number" and source_module.version > 0,
	"bundled dictionary needs a cache version"
)
assert(source_module.build({}).codetable == "wubi86")
local source = require("flash-any.source").load("wubi86")
assert(vim.tbl_contains(source.data["中"], "khk"))
assert(vim.tbl_contains(source.data["文"], "yygy"))
assert(vim.tbl_contains(source.data["，"], ","))
for line in io.lines("lua/flash-any/tables/wubi86.tsv") do
	local text, code = line:match("^(.-)\t(.*)$")
	assert(text and vim.tbl_contains(source.data[text] or {}, code), "missing dictionary row: " .. line)
end

local root = vim.fn.tempname()
vim.fn.mkdir(root, "p")
vim.api.nvim_create_autocmd("VimLeavePre", {
	once = true,
	callback = function()
		vim.fn.delete(root, "rf")
	end,
})
local function engine(spec, name)
	local path = root .. "/" .. name .. ".bin"
	require("flash-any.build").binary({ sources = { spec }, output = path })
	return require("flash-any.native").load(path):new_state()
end
local function match(session, text, query)
	local found = session:scan(0, 1, 1, 1, 1, { text }, query, nil)
	local last
	require("flash-any.grapheme").each(text, function(_, _, _, col)
		last = col
	end)
	for _, item in ipairs(found) do
		if item.pos[2] == 0 and item.end_pos[2] == last then
			return true
		end
	end
	return false
end

local full = engine("wubi86", "full")
assert(match(full, "中", "khk"))
assert(match(full, "中文 with flash", "khkyygy with flash"))
assert(match(full, "，", ","))
assert(match(full, "ASCII", "ASCII"))
assert(not match(full, "中文 with flash", "khkyy with flash"), "full codes must finish before advancing")
local prefix = engine({ name = "wubi86", matcher = "prefix" }, "prefix")
assert(match(prefix, "中文 with flash", "khkyy with flash"))
local padded = engine({ name = "wubi86", append_space_below = 4 }, "padded")
assert(match(padded, "中文", "khk yygy"))
local override = engine({ name = "wubi86", data = { ["中"] = "custom" } }, "override")
assert(match(override, "中", "custom"))
assert(not match(override, "中", "khk"))
print("Wubi 86 compatibility passed: full dictionary, mixed text, punctuation and source overrides")

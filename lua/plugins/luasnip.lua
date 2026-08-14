return {
	"L3MON4D3/LuaSnip",
	dependencies = { "saadparwaiz1/cmp_luasnip" },
	config = function()
		local ls = require("luasnip")
		ls.setup({})

		ls.filetype_extend("typescriptreact", { "typescript" })

		local s = ls.parser.parse_snippet
		ls.add_snippets("python", {
			s({ trig = "cl", dscr = "Log variable name and value (f-string)" }, 'print(f"---$1---{$1}")$0'),
		})
		ls.add_snippets("cs", {
			s(
				{ trig = "cl", dscr = "Log variable name and value (interpolated string)" },
				'Console.WriteLine($"---$1---{$1}");$0'
			),
		})
		ls.add_snippets("javascript", {
			s(
				{ trig = "cl", dscr = "Log variable name and value (template literal)" },
				"console.log(`---$1---${$1}`);$0"
			),
		})
		ls.add_snippets("typescript", {
			s(
				{ trig = "cl", dscr = "Log variable name and value (template literal)" },
				"console.log(`---$1---${$1}`);$0"
			),
		})
	end,
}

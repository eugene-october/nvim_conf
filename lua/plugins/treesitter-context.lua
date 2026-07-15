return {
	"nvim-treesitter/nvim-treesitter-context",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	event = "VeryLazy",
	config = function()
		require("treesitter-context").setup({
			enable = true,
			max_lines = 0,
			min_window_height = 10,
			line_numbers = true,
			multiline_threshold = 20,
			trim_scope = "outer",
			mode = "cursor",
			separator = nil,
			zindex = 20,
		})

		vim.keymap.set("n", "<leader>tc", ":TSContextToggle<CR>", { desc = "Toggle treesitter context" })
	end,
}

return {
	"numToStr/Comment.nvim",
	event = "VeryLazy",
	config = function()
		local api = require("Comment.api")
		require("Comment").setup()

		vim.keymap.set("n", "<leader>cc", api.call("toggle.linewise.current", "g@$"), { expr = true })

		local esc = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
		vim.keymap.set("x", "<leader>cc", function()
			vim.api.nvim_feedkeys(esc, "nx", false)
			api.toggle.linewise(vim.fn.visualmode())
		end)
	end,
}
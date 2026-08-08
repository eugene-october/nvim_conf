return {
	"CopilotC-Nvim/CopilotChat.nvim",
	dependencies = {
		{ "nvim-lua/plenary.nvim", branch = "master" },
	},
	build = "make tiktoken",
	cmd = "CopilotChat",
	keys = {
		{ "<C-S-I>", "<cmd>CopilotChatToggle<CR>", desc = "CopilotChat: Toggle" },
		{ "<leader>ao", "<cmd>CopilotChatToggle<CR>", desc = "CopilotChat: Toggle" },
		{ "<leader>ax", "<cmd>CopilotChatReset<CR>", desc = "CopilotChat: Reset" },
		{ "<leader>as", "<cmd>CopilotChatStop<CR>", desc = "CopilotChat: Stop" },
		{ "<leader>am", "<cmd>CopilotChatModels<CR>", desc = "CopilotChat: Select model" },
		{ "<leader>ap", "<cmd>CopilotChatPrompts<CR>", desc = "CopilotChat: Select prompt" },
		{ "<leader>aC", "<cmd>CopilotChatCommit<CR>", desc = "CopilotChat: Commit message" },
		{ "<leader>ae", "<cmd>CopilotChatExplain<CR>", mode = "x", desc = "CopilotChat: Explain selection" },
		{ "<leader>ar", "<cmd>CopilotChatReview<CR>", mode = "x", desc = "CopilotChat: Review selection" },
		{ "<leader>af", "<cmd>CopilotChatFix<CR>", mode = "x", desc = "CopilotChat: Fix selection" },
		{ "<leader>ao", "<cmd>CopilotChatOptimize<CR>", mode = "x", desc = "CopilotChat: Optimize selection" },
		{ "<leader>ad", "<cmd>CopilotChatDocs<CR>", mode = "x", desc = "CopilotChat: Document selection" },
		{ "<leader>aT", "<cmd>CopilotChatTests<CR>", mode = "x", desc = "CopilotChat: Generate tests" },
	},
	opts = {
		model = "gpt-5.6-sol",
		temperature = 0.1,
		sticky = { "@copilot" },
		trusted_tools = { "file", "glob", "grep" },
		window = {
			layout = "vertical",
			width = 0.5,
		},
		auto_insert_mode = true,
	},
	init = function()
		vim.o.splitright = true
	end,
}

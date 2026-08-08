return {
	"CopilotC-Nvim/CopilotChat.nvim",
	dependencies = {
		{ "nvim-lua/plenary.nvim", branch = "master" },
	},
	build = "make tiktoken",
	cmd = "CopilotChat",
	keys = {
		{ "<C-S-I>", "<cmd>CopilotChatToggle<CR>", desc = "CopilotChat: Toggle" },
		{ "<leader>co", "<cmd>CopilotChatToggle<CR>", desc = "CopilotChat: Toggle" },
		{ "<leader>cx", "<cmd>CopilotChatReset<CR>", desc = "CopilotChat: Reset" },
		{ "<leader>cs", "<cmd>CopilotChatStop<CR>", desc = "CopilotChat: Stop" },
		{ "<leader>cm", "<cmd>CopilotChatModels<CR>", desc = "CopilotChat: Select model" },
		{ "<leader>cp", "<cmd>CopilotChatPrompts<CR>", desc = "CopilotChat: Select prompt" },
		{ "<leader>cC", "<cmd>CopilotChatCommit<CR>", desc = "CopilotChat: Commit message" },
		{ "<leader>ce", "<cmd>CopilotChatExplain<CR>", mode = "x", desc = "CopilotChat: Explain selection" },
		{ "<leader>cr", "<cmd>CopilotChatReview<CR>", mode = "x", desc = "CopilotChat: Review selection" },
		{ "<leader>cf", "<cmd>CopilotChatFix<CR>", mode = "x", desc = "CopilotChat: Fix selection" },
		{ "<leader>co", "<cmd>CopilotChatOptimize<CR>", mode = "x", desc = "CopilotChat: Optimize selection" },
		{ "<leader>cd", "<cmd>CopilotChatDocs<CR>", mode = "x", desc = "CopilotChat: Document selection" },
		{ "<leader>cT", "<cmd>CopilotChatTests<CR>", mode = "x", desc = "CopilotChat: Generate tests" },
	},
	opts = {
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

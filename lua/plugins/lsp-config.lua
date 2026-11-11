local function setup_lsp_keymaps(bufnr)
	local builtin = require("telescope.builtin")
	local opts = { buffer = bufnr, silent = true, noremap = true }

	vim.keymap.set("n", "gd", function() builtin.lsp_definitions({ jump_type = "tab" }) end, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
	vim.keymap.set("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to declaration" }))
	vim.keymap.set("n", "gr", function() builtin.lsp_references({ jump_type = "tab" }) end, vim.tbl_extend("force", opts, { desc = "Find references" }))
	vim.keymap.set("n", "gi", function() builtin.lsp_implementations({ jump_type = "tab" }) end, vim.tbl_extend("force", opts, { desc = "Go to implementation" }))
	vim.keymap.set("n", "gy", function() builtin.lsp_type_definitions({ jump_type = "tab" }) end, vim.tbl_extend("force", opts, { desc = "Go to type definition" }))
	vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
	vim.keymap.set("n", "<leader>ds", builtin.lsp_document_symbols, vim.tbl_extend("force", opts, { desc = "Document symbols" }))
	vim.keymap.set("n", "<leader>ws", builtin.lsp_workspace_symbols, vim.tbl_extend("force", opts, { desc = "Workspace symbols" }))

	vim.keymap.set("n", "<leader>ci", vim.lsp.buf.incoming_calls, vim.tbl_extend("force", opts, { desc = "Incoming calls" }))
	vim.keymap.set("n", "<leader>co", vim.lsp.buf.outgoing_calls, vim.tbl_extend("force", opts, { desc = "Outgoing calls" }))
end

local function project_python(root_dir)
	if not root_dir then
		return nil
	end

	local candidates = {
		root_dir .. "/.venv/bin/python",
		root_dir .. "/.venv/Scripts/python.exe",
	}

	for _, python in ipairs(candidates) do
		if vim.fn.executable(python) == 1 then
			return python
		end
	end
end

return {
	"neovim/nvim-lspconfig",
	dependencies = { "hrsh7th/cmp-nvim-lsp" },
	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()

		vim.diagnostic.config({
			virtual_text = true,
			signs = true,
			underline = true,
			update_in_insert = false,
			severity_sort = true,
		})

        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" }
                    },
                    format = {
                        defaultConfig = {
                            indent_style = "tab",
                            indent_size = "4",
                            tab_width = "4"
                        }
                    }
                }
            }
        })

        vim.lsp.config("pyright", {
            capabilities = capabilities,
            on_init = function(client)
                local python = project_python(client.root_dir)
                if python then
                    client.settings = vim.tbl_deep_extend("force", client.settings or {}, {
                        python = {
                            pythonPath = python,
                        },
                    })
                    client:notify("workspace/didChangeConfiguration", { settings = nil })
                end
            end,
            settings = {
                python = {
                    analysis = {
                        autoSearchPaths = true,
                        useLibraryCodeForTypes = true,
                        diagnosticMode = "workspace",
                    },
                },
            },
        })

        vim.lsp.enable("pyright")

        -- TODO: switch to `tsgo` (microsoft/TypeScript-go, native Go port of TypeScript 7)
        -- once its LSP is marked "done" upstream (currently "in progress" / nearly complete).
        -- nvim-lspconfig already ships `lsp/tsgo.lua`; install via `@typescript/native-preview` or
        -- local `node_modules/.bin/tsgo`. Replace the two lines below with:
        --   vim.lsp.config("tsgo", {})
        --   vim.lsp.enable("tsgo")
        vim.lsp.config("ts_ls", {
            capabilities = capabilities,
        })
        vim.lsp.enable("ts_ls")

		vim.keymap.set("n", "<leader>.", vim.diagnostic.open_float, { desc = "Show diagnostic error messages" })
		vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic" })
		vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic" })
		vim.keymap.set("n", "<leader>m", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(args)
				setup_lsp_keymaps(args.buf)

				vim.keymap.set("n", "<C-LeftMouse>", function()
					require("telescope.builtin").lsp_definitions({ jump_type = "tab" })
				end, { buffer = args.buf, desc = "Go to definition (Ctrl+click)" })
			end,
		})

	end,
}

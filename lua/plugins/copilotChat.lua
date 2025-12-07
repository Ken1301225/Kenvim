local function get_buffer_chat_name()
	local bufnr = vim.api.nvim_buf_get_name(0)
	if bufnr== '' then
		bufnr= 'history_error'
	end
	return vim.fn.sha256(bufnr):sub(1, 16)
end
local path = vim.fn.system("luarocks path --bin")
local rock_path = string.match(path, "export LUA_PATH='([^']*)'")
local rock_cpath = string.match(path, "export LUA_CPATH='([^']*)'")

if rock_path then
  package.path = package.path .. ";" .. rock_path
end

if rock_cpath then
  package.cpath = package.cpath .. ";" .. rock_cpath
end
return {
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		dependencies = {
			{ "nvim-lua/plenary.nvim", branch = "master" },
		},
		build = "make tiktoken",
		opts = {

			window = {
				layout = "vertical", -- 'vertical' | 'horizontal'
				width = 60, -- Fixed width in columns
				height = 20, -- Fixed height in rows
				border = "rounded", -- 'single', 'double', 'rounded', 'solid'
				title = "🤖 AI Assistant",
				zindex = 100, -- Ensure window stays on top
			},

			headers = {
				user = "👤 You",
				assistant = "🤖 Copilot",
				tool = "🔧 Tool",
			},
			separator = "━━",
			model = "claude-sonnet-4.5",
            temperature = 0.7,

            sticky = {"#buffer:active"},
			system_prompt = "请用中文回复所有问题。",
			vim.api.nvim_create_autocmd("BufEnter", {
				pattern = "copilot-*",
				callback = function()
					vim.opt_local.relativenumber = false
					vim.opt_local.number = false
					vim.opt_local.conceallevel = 0
                    vim.cmd('CopilotChatLoad ' .. get_buffer_chat_name())
				end,
			}),
		},
		keys = {
			-- 你可以在这里自定义快捷键
			{ "<leader>cc", ":CopilotChat<CR>", desc = "Open Copilot Chat" },
			{ "<leader>ce", ":CopilotChatExplain<CR>", desc = "Explain code" },
			{ "<leader>cf", ":CopilotChatFix<CR>", desc = "Fix code" },
			{ "<leader>cs", ":CopilotChatStop<CR>", desc = "Stop generation" },
			{ "<leader>cS", function()
				vim.cmd('CopilotChatSave ' .. get_buffer_chat_name())
			end, desc = "Save" },
			{ "<leader>cl", function()
				vim.cmd('CopilotChatLoad ' .. get_buffer_chat_name())
			end, desc = "Load" },
		},

	},
}

return {
	"saghen/blink.cmp",
	version = "*",
	dependencies = {
		"hrsh7th/nvim-cmp",
		"rafamadriz/friendly-snippets",
	},
	event = "VeryLazy", --VeryLazy
	opts = {
		completion = {
			documentation = {
				auto_show = true, -- true
				window = { border = "rounded" },
			},
		},
		keymap = {
			preset = "super-tab",
		},
		sources = {
			default = { "path", "snippets", "buffer", "lsp" }, -- "path", "snippets",
			per_filetype = {
				tex = { "lsp", "snippets" }, --"buffer",
			},
		},
		cmdline = {
			sources = function()
				local cmd_type = vim.fn.getcmdtype()
				if cmd_type == "/" then
					return { "buffer" }
				end
				if cmd_type == ":" then
					return { "cmdline" }
				end
				return {}
			end,
			keymap = {
				preset = "super-tab",
			},
			completion = {
				menu = {
					auto_show = true,
				},
			},
		},
	},
}

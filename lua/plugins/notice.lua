-- lazy.nvim
return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
		lsp = {
			progress = { enabled = true },
			hover = { enabled = true },
			signature = { enabled = true },
			message = { enabled = true },
		},
		presets = {
			bottom_search = true, -- 把 / 搜索框移到底部
			command_palette = true, -- 把 cmdline 和 popupmenu 合并
			long_message_to_split = true,
			lsp_doc_border = true, -- LSP hover 有边框
		},
		routes = {
			-- 这里可以加过滤规则，忽略无用提示
		},
		notify = {
			enabled = true, -- 启用 notify
		}, -- add any options here
	},
	dependencies = {
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- OPTIONAL:
		--   `nvim-notify` is only needed, if you want to use the notification view.
		--   If not available, we use `mini` as the fallback
		"rcarriga/nvim-notify",
	},keys = {
      {
        "<leader>nn",
        function()
          require("noice").cmd("history")
        end,
        desc = "查看通知历史 (Noice)",
      },
      {
        "<leader>nc",
        function()
          require("noice").cmd("dismiss")
        end,
        desc = "清除所有通知 (Noice)",
      },
    },
    config = function(_, opts)
      require("noice").setup(opts)
      -- 如果要统一使用 nvim-notify 显示
      vim.notify = require("notify")
    end,
  
}

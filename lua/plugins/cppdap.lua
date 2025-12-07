return {
	"mfussenegger/nvim-dap",
	dependencies = {
		{
			"theHamsta/nvim-dap-virtual-text",
			config = function(_, opts)
				require("nvim-dap-virtual-text").setup(opts)
			end,
		},
		{
			"rcarriga/nvim-dap-ui",
			opts = {
				layouts = {
					{
						elements = {
							"scopes",
						},
						size = 25,
						position = "left",
					},
					{
						elements = { "repl", "console" },
						size = 10,
						position = "bottom",
					},
				},
			},
			config = function(_, opts)
				require("dapui").setup(opts)
            end,
			dependencies = { "nvim-neotest/nvim-nio" },
			keys = {
				{ "<leader>du", "<cmd>lua require('dapui').toggle()<CR>", desc = "Debug toggle ui" },
			},
		},
		{
			"mfussenegger/nvim-dap-python",
			config = function(_, opts)
				require("dap-python").setup("/home/ken/miniconda3/envs/ml/bin/python")
			end,
		},
	},
	config = function()
		local dap = require("dap")
		dap.adapters.cppdbg = {
			id = "cppdbg",
			type = "executable",
			command = "/home/ken/.local/share/cpptools/extension/debugAdapters/bin/OpenDebugAD7",
		}
		dap.configurations.cpp = {
			{
				name = "Launch file",
				type = "cppdbg",
				request = "launch",
				program = function()
					return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
				end,
				cwd = "${workspaceFolder}",
				stopAtEntry = true,
				setupCommands = {
					{
						text = "-enable-pretty-printing",
						description = "enable pretty printing",
						ignoreFailures = false,
					},
				},
			},
			{
				name = "Attach to gdbserver :1234",
				type = "cppdbg",
				request = "launch",
				MIMode = "gdb",
				miDebuggerServerAddress = "localhost:1234",
				miDebuggerPath = "/usr/bin/gdb",
				cwd = "${workspaceFolder}",
				program = function()
					return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
				end,
				setupCommands = {
					{
						text = "-enable-pretty-printing",
						description = "enable pretty printing",
						ignoreFailures = false,
					},
				},
			},
		}
		setupCommands = {
			{
				text = "-enable-pretty-printing",
				description = "enable pretty printing",
				ignoreFailures = false,
			},
		}

		dap.configurations.c = dap.configurations.cpp
		dap.configurations.rust = dap.configurations.cpp
	end,
	keys = {
		{ "<leader>db", "<cmd>:DapToggleBreakpoint<CR>", desc = "Debug set breakpoint" },
		{ "<leader>dn", "<cmd>:DapNew<CR>", desc = "Debug start" },
		{ "<F1>", "<cmd>:DapContinue<CR>", desc = "Debug continue" },
		{ "<F2>", "<cmd>:DapStepOver<CR>", desc = "Debug stepover" },
		{ "<F3>", "<cmd><DapInto<CR>", desc = "Debug into" },
		{ "<leader>dq", "<cmd>:lua require('dap').terminate()<CR>", desc = "debug quit" },
		{ "<leader>dw", '<cmd>lua require("dapui").float_element("watches")<CR>', desc = "debug window" },
	},
}

return {
	"mason-org/mason.nvim",
	dependencies = {
		"neovim/nvim-lspconfig",
		"mason-org/mason-lspconfig.nvim",
	},
	opts = {},
	config = function(_, opts)
		require("mason").setup(opts)
		local registry = require("mason-registry")

		local function setup(name, config)
			local success, package = pcall(registry.get_package, name)
			if success and not package:is_installed() then
				package:install()
			end

			local nvim_lsp = require("mason-lspconfig").get_mappings().package_to_lspconfig[name]
			config.capabilities = require("blink.cmp").get_lsp_capabilities()
			config.on_attach = function(client)
				client.server_capabilities.documentFormattingProvider = false
				client.server_capabilities.documentRangeFormattingProvider = false
			end
			vim.lsp.enable(nvim_lsp)
			vim.lsp.config(nvim_lsp, config)
		end
		setup("lua-language-server", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
				},
			},
		})
		setup("pyright", {
			settings = {
				python = {
					analysis = {
						typeCheckingMode = "basic", -- 可选: off, basic, strict
						autoImportCompletions = true,
						useLibraryCodeForTypes = true,
					},
				},
			},
		})
		setup("texlab", {
			settings = {
				texlab = {
					build = {
						-- 显式指定使用 latexmk 作为构建工具 (texlab 默认就是 latexmk)
						executable = "latexmk",
						-- 默认情况下，在保存时构建文档，并执行前向搜索
						forwardSearchAfter = true,
						onSave = true,
						-- 传递给 latexmk 的参数，其中 -xelatex 告诉 latexmk 使用 xelatex
						args = {
							"-interaction=nonstopmode",
							"-synctex=1",
							"-xelatex", -- <--- 关键：告诉 latexmk 使用 xelatex
							"%f", -- %f 会被替换为当前 TeX 文件的路径
							-- 如果你希望 latexmk 将输出文件放到特定目录，可以添加
							-- "-outdir=build",
							-- "-auxdir=build",
						},
					},
					forwardSearch = {
						executable = "zathura",
						args = {
							"--synctex-forward", -- Zathura 用于正向搜索的参数
							"%l:1:%f", -- 行号:列号:源文件路径
							"%p", -- PDF 文件路径
						},
					},
					-- 可以配置其他选项，例如对 "check" 行为的调整
					-- check = {
					--     onSave = true,
					--     onType = false, -- 如果onType导致卡顿，可以尝试关闭
					-- },
					-- ... 其他 texlab 配置
				},
			},
		})
		setup("clangd", {
			cmd = {
				"clangd",
				"--query-driver=**",
			},
			filetypes = { "c", "cpp", "objc", "objcpp" },
		})
		vim.diagnostic.config({
			virtual_text = true,
			update_in_insert = true,
		})
	end,
}

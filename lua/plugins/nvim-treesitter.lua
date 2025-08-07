return {
	"nvim-treesitter/nvim-treesitter",
	event = "BufReadPost",
	main = "nvim-treesitter.configs",
    opts = {
        ensure_installed = {"lua", "toml", "python","c","cpp","html"},
        highlight = { enable = true },
    }
}

return {
	{
		"williamboman/mason.nvim",
		cmd = "Mason",
		opts = {},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		event = "BufReadPost",
		dependencies = { "williamboman/mason.nvim" },
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
		event = "BufReadPost",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
		},
		config = function ()
			local servers_to_enable = { "clangd", "clang-format", "basedpyright", "ruff" }
			for _, server_name in ipairs(servers_to_enable) do
				vim.lsp.enable(server_name)
			end
		end
	}
}

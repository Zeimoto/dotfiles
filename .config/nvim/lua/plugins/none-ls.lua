--None-LS - a fork of Null-LS
-- Privdes tools such as ESLINT, PRETTIER and RUBOCOP as an LSP into NEOVIM
return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.stylua,
--				null_ls.builtins.diagnostics.eslint_d,
--        null_ls.builtins.formatting.kulala,
				null_ls.builtins.formatting.black,
				null_ls.builtins.formatting.pretty_php,
				null_ls.builtins.formatting.isort,
				null_ls.builtins.formatting.prettier,
			},
		})

		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}

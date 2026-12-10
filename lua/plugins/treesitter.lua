return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	priority = 1000,
	build = ":TSUpdate",

	config = function()
		require("nvim-treesitter").setup()

		require("nvim-treesitter").install({
			"c",
			"cpp",
			"lua",
			"python",
			"css",
			"javascript",
			"typescript",
			"gitignore",
			"gitattributes",
			"rust",
			"yaml",
			"markdown",
			"markdown_inline",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "*",
			callback = function()
				local ft = vim.bo.filetype
				local lang = vim.treesitter.language.get_lang(ft) or ft

				-- returns true if a parser is installed/loadable for this lang, false otherwise (no error)
				if vim.treesitter.language.add(lang) then
					vim.treesitter.start()
					vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

					-- only use treesitter indent if the language has indent queries
					-- otherwise it indents everything to column 0 (e.g. qmljs)
					if vim.treesitter.query.get(lang, "indents") then
						vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end
			end,
		})
	end,
}

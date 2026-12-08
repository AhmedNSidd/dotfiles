return {
	-- 1) VimTeX for editing & building
	{
		"lervag/vimtex",
		ft = { "tex", "bib" },
		init = function()
			-- Set globals BEFORE the plugin/ftplugin loads.
			vim.g.vimtex_compiler_method = "latexmk"
			vim.g.vimtex_view_method = "skim"
			vim.g.vimtex_quickfix_mode = 0

			-- \lb opens the built PDF in Ardia (the default browser)
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "tex",
				callback = function(args)
					vim.keymap.set("n", "<localleader>lb", function()
						vim.fn.jobstart({ "open", "-a", "Ardia", vim.fn.expand("%:p:r") .. ".pdf" })
					end, { buffer = args.buf, desc = "LaTeX: open PDF in browser" })
				end,
			})
		end,
	},

	-- Add cmp-vimtex for better LaTeX completions
	{
		"micangl/cmp-vimtex",
		ft = { "tex" },
		dependencies = { "hrsh7th/nvim-cmp", "lervag/vimtex" },
		config = function()
			require("cmp_vimtex").setup()
		end,
	},
}

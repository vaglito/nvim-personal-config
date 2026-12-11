return {
	"Ferouk/bearded-nvim",
	name = "bearded",
	lazy = false,
	priority = 1000,
	build = function()
		local doc = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy", "bearded", "doc")
		pcall(vim.cmd, "helptags " .. doc)
	end,
	config = function()
		require("bearded").setup({
			flavor = "arc",
			transparent = false,
			bold = true,
			italic = true,
			dim_inactive = false,
			terminal_colors = true,
		})
		vim.cmd.colorscheme("bearded")
	end,
}

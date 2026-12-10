do
	--  Some autocommands to run build steps for certain plugins after
	--  they are installed or updated.

	local function run_build(name, cmd, cwd)
		local result = vim.system(cmd, { cwd = cwd }):wait()
		if result.code ~= 0 then
			local stderr = result.stderr or ""
			local stdout = result.stdout or ""
			local output = stderr ~= "" and stderr or stdout
			if output == "" then
				output = "No output from build command."
			end
			vim.notify(("Build failed for %s:\n%s"):format(name, output), vim.log.levels.ERROR)
		end
	end

	-- This autocommand runs after a plugin is installed or updated and
	--  runs the appropriate build command for that plugin if necessary.
	--
	-- See `:help vim.pack-events`
	vim.api.nvim_create_autocmd("PackChanged", {
		callback = function(ev)
			local name = ev.data.spec.name
			local kind = ev.data.kind
			if kind ~= "install" and kind ~= "update" then
				return
			end

			if name == "telescope-fzf-native.nvim" and vim.fn.executable("make") == 1 then
				run_build(name, { "make" }, ev.data.path)
				return
			end

			if name == "LuaSnip" then
				if vim.fn.has("win32") ~= 1 and vim.fn.executable("make") == 1 then
					run_build(name, { "make", "install_jsregexp" }, ev.data.path)
				end
				return
			end

			if name == "nvim-treesitter" then
				if not ev.data.active then
					vim.cmd.packadd("nvim-treesitter")
				end
				vim.cmd("TSUpdate")
				return
			end
		end,
	})
end

--- Because most plugins are hosted on GitHub, you can use the helper
--- function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo)
	return "https://github.com/" .. repo
end

vim.cmd.packadd("nvim.undotree")

vim.pack.add({
	-- gh 'nvim-tree/nvim-web-devicons', -- optional -- gets mocked by mini.icons
	gh("nvim-tree/nvim-tree.lua"),
})

vim.pack.add({
	-- dependencies
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-telescope/telescope-fzf-native.nvim"), -- optional but recommended

	-- plugin
	gh("nvim-telescope/telescope.nvim"),

	-- extension
	gh("nvim-telescope/telescope-file-browser.nvim"),
	gh("nvim-telescope/telescope-ui-select.nvim"),
})

vim.pack.add({
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
	gh("nvim-treesitter/nvim-treesitter-context"),
})

vim.pack.add({
	-- color schemes
	{ src = gh("niyabits/calvera-dark.nvim") },
	{ src = gh("catppuccin/nvim"), name = "catppuccin" },

	-- modicator is dependent on color scheme
	gh("mawkler/modicator.nvim"),
})

vim.pack.add({ gh("windwp/windline.nvim") })

vim.pack.add({ gh("lewis6991/gitsigns.nvim") })

vim.pack.add({
	gh("tpope/vim-fugitive"),
	gh("junegunn/gv.vim"),
})

vim.pack.add({
	gh("numToStr/Comment.nvim"),
	gh("JoosepAlviste/nvim-ts-context-commentstring"),
})

vim.pack.add({ gh("mattn/emmet-vim") })

vim.pack.add({
	gh("lukas-reineke/indent-blankline.nvim"),
})

-- Highlight todo, notes, etc in comments
vim.pack.add({ gh("folke/todo-comments.nvim") })

-- Wilder has issues like https://github.com/gelguy/wilder.nvim/issues/187
-- and a stream of errors on command suggestions (Observed
-- while manually running :Lspsaga diagnostic_jump_next)
-- vim.pack.add({
-- 	gh("romgrk/fzy-lua-native"),
-- 	gh("gelguy/wilder.nvim"),
-- })

vim.pack.add({ gh("RRethy/vim-illuminate") })

vim.pack.add({
	gh("nvim-mini/mini.nvim"),
	gh("folke/which-key.nvim"),
})

vim.pack.add({ gh("j-hui/fidget.nvim") })
vim.pack.add({
	gh("neovim/nvim-lspconfig"),
	gh("mason-org/mason.nvim"),
	gh("mason-org/mason-lspconfig.nvim"),
	gh("WhoIsSethDaniel/mason-tool-installer.nvim"),
})
vim.pack.add({ gh("nvimdev/lspsaga.nvim") })

vim.pack.add({ gh("stevearc/conform.nvim") })

vim.pack.add({ { src = gh("L3MON4D3/LuaSnip"), version = vim.version.range("2.*") } })
vim.pack.add({ gh("rafamadriz/friendly-snippets") })
vim.pack.add({ { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") } })

vim.pack.add({
	gh("MunifTanjim/nui.nvim"),
	gh("m4xshen/hardtime.nvim"),
})

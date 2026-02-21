function _G.get_oil_winbar()
	local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
	local dir = require("oil").get_current_dir(bufnr)
	if dir then
		return vim.fn.fnamemodify(dir, ":~")
	else
		-- If there is no current directory (e.g. over ssh), just show the buffer name
		return vim.api.nvim_buf_get_name(0)
	end
end

return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {},
	-- Optional dependencies
	dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
	config = function()
		require("oil").setup({
			view_options = {
				show_hidden = true,
				is_always_hidden = function(name, bufnr)
					local paths_to_check = { "/", "/../" }
					local is_godot_project = false
					local cwd = vim.fn.getcwd()

					-- iterate over paths and check
					for key, value in pairs(paths_to_check) do
						if vim.uv.fs_stat(cwd .. value .. "project.godot") then
							is_godot_project = true
							break
						end
					end
					-- for godot projects ignore *.uid files
					if is_godot_project then
						-- ignore *.uid files introduced in godot 4.4
						if vim.endswith(name, ".uid") then
							return true
						end
						-- ignore server.pipe file
						if name == "server.pipe" then
							return true
						end
					else
						return false
					end
				end,
			},

			watch_for_changes = true,
			win_options = {
				winbar = "%!v:lua.get_oil_winbar()",
			},
			keymaps = {
				-- enter
				["e"] = { "actions.select", mode = "n" },
				-- rewind
				["r"] = { "actions.parent", mode = "n" },
				-- cd this folder
				["cd"] = { "actions.cd", mode = "n" },
				-- close
				["<esc>"] = { "actions.close", mode = "n" },
			},
			border = "solid",
			float = {
				max_height = 20,
				override = function(conf)
					local win = vim.api.nvim_get_current_win()
					local winpos = vim.api.nvim_win_get_position(win)
					local winsize = {
						vim.api.nvim_win_get_width(win),
						vim.api.nvim_win_get_height(win),
					}
					local confsize = {
						width = winsize[1] - 2,
						height = math.min(conf["height"], winsize[2] - 2),
					}
					local addConf = {
						width = confsize["width"],
						height = confsize["height"],
						row = winpos[1] + winsize[2] - confsize["height"],
						col = winpos[2],
					}

					for key, value in pairs(addConf) do
						conf[key] = value
					end
					return conf
				end,
			},
		})
	end,
	keys = {
		--project view floating
		{ "<leader>pv", "<CMD>Oil --float<CR>", desc = "open oil(file explorer) in floating mode" },
		--project view fullscreen
		{ "<leader>pV", "<CMD>Oil<CR>", desc = "open oil(file explorer)" },
	},
}

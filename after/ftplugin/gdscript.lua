local port = os.getenv 'GDScript_Port' or '6005'
local cmd = vim.lsp.rpc.connect('127.0.0.1', tonumber(port))
local pipe = "/tmp/godot.pipe" -- I use /tmp/godot.pipe

vim.lsp.start({
	name = "Godot",
	cmd = cmd,
	root_dir = vim.fs.dirname(vim.fs.find({ "project.godot", ".git" }, { upward = true })[1]),
	on_attach = function(client, bufnr)
		local is_server_running = vim.uv.fs_stat(pipe)
        if not is_server_running then
            vim.fn.serverstart(pipe)
        end
	end,
})

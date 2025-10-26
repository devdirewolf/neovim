local function find_git_root()
	-- Use the current buffer's path as a starting point
	local current_file = vim.api.nvim_buf_get_name(0)
	-- Find the .git directory upward from the current file
	local git_dir = vim.fs.find({ ".git" }, { path = current_file, upward = true, type = "directory" })[1]

	if git_dir then
		-- vim.fs.find returns the path to the .git directory itself,
		-- so we need to get its parent directory.
		return vim.fn.fnamemodify(git_dir, ":h")
	end

	-- If no .git directory is found, you can return a default or nil
	return nil
end

return {
    cmd = {"gopls"},
    filetypes = {"go"},
    settings = {
        golang = {
            gopls = {
                ["experimental-use-semantic-tokens"] = true -- Example Go setting
            }
        }
    }
}

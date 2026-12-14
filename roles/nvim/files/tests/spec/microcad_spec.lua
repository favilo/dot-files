describe("microcad Tree-sitter registration", function()
  it("registers the upstream grammar with the current nvim-treesitter API", function()
    vim.api.nvim_exec_autocmds("User", { pattern = "TSUpdate" })
    local parser = require("nvim-treesitter.parsers").mucad
    assert.is_not_nil(parser)
    assert.equals("https://github.com/mucad-lang/mucad", parser.install_info.url)
    assert.equals("editors/tree-sitter-mucad", parser.install_info.location)
    assert.equals("mucad", vim.treesitter.language.get_lang("microcad"))
  end)

  it("detects all supported µcad extensions", function()
    for _, extension in ipairs({ "mu", "mcad", "ucad", "µcad" }) do
      assert.equals("microcad", vim.filetype.match({ filename = "example." .. extension }))
    end
  end)
end)

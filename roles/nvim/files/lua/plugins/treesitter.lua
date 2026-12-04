vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").mucad = {
      install_info = {
        url = "https://github.com/mucad-lang/mucad",
        branch = "main",
        location = "editors/tree-sitter-mucad",
        queries = "editors/tree-sitter-mucad/queries",
      },
    }
  end,
})
vim.treesitter.language.register("mucad", { "microcad", "mcad", "ucad", "µcad" })
vim.filetype.add({
  extension = {
    mu = "microcad",
    mcad = "microcad",
    ucad = "microcad",
    ["µcad"] = "microcad",
  },
})

local M = {}

function M.setup()
  local ok, mr = pcall(require, "mason-registry")
  if not ok then
    return
  end

  local Package = require("mason-core.package")

  local custom_source = {}
  custom_source.__index = custom_source

  local quint_spec = {
    schema = "registry+v1",
    name = "quint-language-server",
    description = "Quint Language Server",
    homepage = "https://quint.sh",
    licenses = { "Apache-2.0" },
    categories = { "LSP" },
    languages = { "Quint" },
    source = {
      id = "pkg:npm/@informalsystems/quint-language-server@0.21.0",
    },
    bin = {
      ["quint-language-server"] = "npm:quint-language-server",
    },
  }

  local pkg = Package:new(quint_spec, custom_source)

  function custom_source:get_package(name)
    if name == "quint-language-server" then
      return pkg
    end
  end
  function custom_source:get_all_package_names()
    return { "quint-language-server" }
  end
  function custom_source:get_all_package_specs()
    return { quint_spec }
  end
  function custom_source:is_installed()
    return true
  end
  function custom_source:is_same_location(other)
    return other == self
  end
  function custom_source:get_display_name()
    return "custom"
  end
  function custom_source:serialize()
    return { proto = "custom", name = "custom" }
  end

  -- Wrap as a LazySource entry for Mason's LazySourceCollection.
  local custom_source_entry = {
    type = "custom",
    id = "custom",
    get = function()
      return custom_source
    end,
    is_same_location = function()
      return false
    end,
  }

  table.insert(mr.sources.list, 1, custom_source_entry)
end

return M

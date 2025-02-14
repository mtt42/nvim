local lspconfig = require("lspconfig")
local schemastore = require("schemastore")

local cloudformation_schema = vim.fn.expand("~/.config/nvim/schemas/cloudformation.schema.json")

lspconfig.yamlls.setup {
  settings = {
    yaml = {
      schemas = vim.tbl_extend("force",
        schemastore.yaml.schemas(),
        {
          [cloudformation_schema] = {
            "/*.yaml",
            "/*.yml",
            "template.yaml",
            "templates/**/*.yaml",
            "templates/**/*.yml",
            "*.template",
            "*.cf.yaml",
            "*.cf.yml",
          },
        }
      ),
      keyOrdering = false,
    },
  },
}

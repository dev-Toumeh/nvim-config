-- Machine-specific settings. Copy this file to lua/config/local.lua and adjust:
--   cp lua/config/local.example.lua lua/config/local.lua
-- lua/config/local.lua is ignored by git. Every key is optional.
return {
  -- Files/folders yamlls validates against the Docker Compose schema.
  compose_schema_paths = {
    vim.fn.expand("~/projects/my-compose-project"),
  },

  -- Symfony project where Telescope's find_files also ignores src/.
  symfony_project = vim.fn.expand("~/projects/symfony-project"),
}

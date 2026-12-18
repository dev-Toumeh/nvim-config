-- Loads lua/config/local.lua (machine-specific, ignored by git) if it exists.
local ok, settings = pcall(require, "config.local")
if not ok or type(settings) ~= "table" then
  settings = {}
end

return {
  -- Default: let yamlls apply the Compose schema to compose files anywhere.
  compose_schema_paths = settings.compose_schema_paths
    or { "docker-compose*.yml", "docker-compose*.yaml", "compose*.yml", "compose*.yaml" },
  symfony_project = settings.symfony_project,
}

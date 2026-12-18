# nvim-config
my neovim configuration

## Machine-specific settings

Personal paths stay out of git. Paths inside the config are built with
`vim.fn.stdpath("config")` / `vim.fn.stdpath("data")`, and per-machine values live in
`lua/config/local.lua`, which is listed in `.gitignore`.

```sh
cp lua/config/local.example.lua lua/config/local.lua
```

| Key | Used by | If missing |
|---|---|---|
| `compose_schema_paths` | yamlls: files/folders validated with the Docker Compose schema | Compose schema applies to `docker-compose*.yml` / `compose*.yml` files |
| `symfony_project` | Telescope find files: also ignores `src/` inside this project | Nothing extra is ignored |

`lua/config/machine.lua` loads the file and supplies those defaults, so Neovim also starts
without it.

The PHP debugger expects [vscode-php-debug](https://github.com/xdebug/vscode-php-debug)
built in `lua/utils/vscode-php-debug` (also ignored by git).

## ToDo

- add none-ls XML server
- check how can you manage the twig format

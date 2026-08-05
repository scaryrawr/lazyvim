# Neovim Config — Repository Guidelines

## Project Structure & Module Organization

This is a personal Neovim configuration built on the LazyVim starter.

- `init.lua` bootstraps lazy.nvim and should stay minimal.
- `lua/config/` holds editor-wide setup: `lazy.lua` (plugin manager bootstrap), `options.lua`, `keymaps.lua`, `autocmds.lua`.
- `lua/plugins/` holds custom Lazy plugin specs and overrides (one file per plugin).
- `lazyvim.json` enables LazyVim extras and pins the install version.
- `lazy-lock.json` pins plugin revisions; update only when intentionally upgrading plugins.
- `.neoconf.json` configures Neovim's built-in LSP (neodev, lua_ls) and should not be hand-edited unless necessary.

## Build, Test, and Development Commands

| Command | Purpose |
|---|---|
| `nvim --headless '+qa'` | Full smoke test — ensures config loads without errors |
| `nvim --headless '+lua require("plugins.theme")' '+qa'` | Scoped smoke test for a touched plugin module |
| `stylua init.lua lua/**/*.lua` | Format Lua (requires `stylua`; not installed in default env) |

## Coding Style & Naming Conventions

- Keep new behavior in the existing layout; avoid new top-level entrypoints.
- Put editor defaults in `lua/config/`, plugin specs in `lua/plugins/`.
- Prefer extending `opts`, `init`, or small overrides over copying upstream configs.
- Match the style in `stylua.toml`: 2-space indentation, 120-column width.
- Plugin specs must return Lazy-compatible tables.

## Testing Guidelines

- Validate every change with `nvim --headless '+qa'`.
- For targeted plugin changes, use a module-specific `require(...)` smoke test before the full test.

## Commit & Pull Request Guidelines

- Keep commits focused; prefer atomic changes per file or per logical concern.
- Avoid changing `lazy-lock.json` unless the task is explicitly about plugin updates.

## Agent-Specific Instructions

- Treat `AGENTS.md` as the shared source of truth for repo structure, conventions, and validation.
- When changing plugin behavior, preserve the LazyVim-first structure and override only the parts this repo customizes.
- The copilot-instructions at `.github/copilot-instructions.md` add Copilot-specific guidance on top of these rules.
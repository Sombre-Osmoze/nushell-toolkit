# Keybindings — Osmoze Cross-Editor Reference
# Based on VSCode customisation as the source of truth.

## Philosophy
Alt = line-level navigation (Xcode: Cmd+Left/Right)
Ctrl = action-level (run, build, goto, move)
Ctrl+Shift = panel/visibility toggles
Typography shortcuts (comment, format) follow the "closest to standard" principle.

---

## Navigation

| Action              | VSCode          | micro           | Kate            |
|---------------------|-----------------|-----------------|-----------------|
| Line start          | Alt+Left        | Alt+Left        | Alt+Left        |
| Line end            | Alt+Right       | Alt+Right       | Alt+Right       |
| Select to line start| Alt+Shift+Left  | Alt+Shift+Left  | Alt+Shift+Left  |
| Select to line end  | Alt+Shift+Right | Alt+Shift+Right | Alt+Shift+Right |
| Go to line          | Ctrl+L          | Ctrl+L          | Ctrl+L ✓        |
| Go to definition    | Ctrl+J          | Ctrl+J          | via LSP plugin  |
| Navigate back       | Ctrl+Left       | (word left)     | —               |
| Navigate forward    | Ctrl+Right      | (word right)    | —               |

## Editing

| Action              | VSCode          | micro           | Kate            |
|---------------------|-----------------|-----------------|-----------------|
| Move line up        | Ctrl+Up         | Ctrl+Up         | Ctrl+Up         |
| Move line down      | Ctrl+Down       | Ctrl+Down       | Ctrl+Down       |
| Toggle comment      | (default Ctrl+/) | Alt+/  Ctrl+_  | Ctrl+/          |
| Format document     | (default)       | Alt+F           | via LSP         |

## LSP (micro + Kate via lsp plugin)

| Action              | VSCode          | micro           |
|---------------------|-----------------|-----------------|
| Autocomplete        | Ctrl+Space      | Ctrl+Space      |
| Go to definition    | Ctrl+J          | Ctrl+J / Alt+D  |
| Hover / docs        | —               | Alt+K           |
| Find references     | —               | Alt+R           |
| Format              | (on save)       | Alt+F           |

## Run / Debug (VSCode-specific, no equivalent in micro/Kate)

| Action              | VSCode          |
|---------------------|-----------------|
| Start debug/run     | Ctrl+R          |
| Stop                | Ctrl+Shift+,    |
| Continue            | Ctrl+Alt+Y      |
| Build task          | Ctrl+B          |
| Toggle breakpoints  | Ctrl+Y          |
| Debug all tests     | Ctrl+U          |
| Debug last run      | Ctrl+Shift+U    |
| Debug at cursor     | Ctrl+Alt+U      |

## Panel / sidebar (VSCode-specific)

| Action              | VSCode          |
|---------------------|-----------------|
| Toggle sidebar      | Ctrl+Shift+9    |
| Toggle aux bar      | Ctrl+Shift+0    |
| Maximize editor     | Ctrl+Shift+Enter|

---

## Files

| App     | File                                                              |
|---------|-------------------------------------------------------------------|
| VSCode  | ~/.config/Code - OSS/User/keybindings.json                        |
| micro   | ~/.config/micro/bindings.json                                     |
|         | → synced from: nushell-toolkit/keybindings/micro.json             |
| Kate    | ~/.local/share/kxmlgui5/katepart/katepart5ui.rc (ActionProperties)|
| nushell | terminal/colors.nu (keybindings section)                          |

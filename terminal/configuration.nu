

$env.EDITOR = "micro"
$env.VISUAL = "micro"

# Prompt

use shell.nu dashboard

$env.PROMPT_COMMAND = {|| dashboard create_left_prompt }

# Hooks (overlay auto-load: Swift, …)

source ./hooks.nu

# Zoxide

source ~/.zoxide.nu

# Configuration

$env.config.show_banner = false

## ls
$env.config.ls.clickable_links = true

## rm
$env.config.rm.always_trash = true

## table
$env.config.table.mode = 'dots'
$env.config.table.show_empty = true

## datetime — compact fixed-width format prevents modified column from wrapping
$env.config.datetime_format.table  = "%d %b %H:%M"  # "05 Jul 18:23" — 12 chars, no wrap
$env.config.datetime_format.normal = "%Y-%m-%d %H:%M"

## history
$env.config.history.max_size = 1_000_000
$env.config.history.sync_on_enter = true
$env.config.history.file_format = 'sqlite'

## completions
$env.config.completions.case_sensitive = false
$env.config.completions.quick = true
$env.config.completions.partial = true
$env.config.completions.algorithm = 'fuzzy'
### completion externals
$env.config.completions.external.enable = true

## filesize
$env.config.filesize.unit = 'metric'
$env.config.filesize.precision = 2

## footer mode
$env.config.footer_mode = 'auto'

# Colors — DeeperMagma theme (hex overrides, must come last)
source ./colors.nu

## Custom

source ../completions.nu
source ../commands.nu
source ../library/environments.nu

# Aliases
source ./aliases.nu

# OS specific
let host = sys host
print $host

# Clipboard aliases — source at the TOP LEVEL: aliases defined inside an
# if-block are scoped to it and do not persist. Edit this line for your
# platform: ./void.nu (Linux/Void), ./macos.nu (Darwin), ./windows.nu.
source ./void.nu


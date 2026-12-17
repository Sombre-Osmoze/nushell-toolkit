# colors.nu — Osmoze terminal color configuration
# Part of osmoze/nushell-toolkit
#
# Detects KDE color scheme (DeeperMagma / OxygenatedBlood) and applies
# matching colors for color_config, LS_COLORS, and menus.

# ---------------------------------------------------------------------------
# KDE theme detection
# ---------------------------------------------------------------------------

let kde_scheme = (
    try { kreadconfig6 --group General --key ColorScheme --file ~/.config/kdeglobals | str trim }
    catch { "DeeperMagma" }
)
let is_light = ($kde_scheme == "OxygenatedBlood")

# ---------------------------------------------------------------------------
# LS_COLORS — theme-aware file listing colors (true-color 24-bit)
# ---------------------------------------------------------------------------

$env.LS_COLORS = if $is_light {
    # Oxygenated Blood — darker colors for paper background (#faf6f0)
    # RGB values are dark, readable against warm white
    (
        "di=1;38;2;79;69;67"      # directories — neutral.400 bold  (#4f4543)
      + ":fi=38;2;56;46;44"       # files       — neutral.300        (#382e2c)
      + ":ex=1;38;2;179;57;45"    # executables — primary.500 bold   (#b3392d)
      + ":ln=38;2;97;1;1"         # symlinks    — primary.300 blood  (#610101)
      + ":or=38;2;202;48;91"      # broken      — rose-red           (#ca305b)
      + ":pi=38;2;122;40;31"      # pipes       — primary.400        (#7a281f)
      + ":so=38;2;122;40;31"      # sockets     — primary.400
      + ":bd=38;2;79;69;67"       # block dev   — neutral.400
      + ":cd=38;2;79;69;67"       # char dev    — neutral.400
      + ":su=1;38;2;97;1;1"       # setuid      — blood bold
      + ":sg=1;38;2;97;1;1"       # setgid      — blood bold
      + ":tw=1;38;2;79;69;67"     # sticky+w    — neutral.400 bold
      + ":ow=1;38;2;79;69;67"     # other-w     — neutral.400 bold
      + ":*.tar=38;2;122;40;31:*.zip=38;2;122;40;31:*.gz=38;2;122;40;31"
      + ":*.xz=38;2;122;40;31:*.zst=38;2;122;40;31:*.bz2=38;2;122;40;31"
      + ":*.7z=38;2;122;40;31:*.rar=38;2;122;40;31"
      + ":*.png=38;2;97;1;1:*.jpg=38;2;97;1;1:*.jpeg=38;2;97;1;1"
      + ":*.gif=38;2;97;1;1:*.svg=38;2;97;1;1:*.webp=38;2;97;1;1"
      + ":*.mp4=38;2;179;57;45:*.mp3=38;2;179;57;45:*.mkv=38;2;179;57;45"
      + ":*.flac=38;2;179;57;45:*.wav=38;2;179;57;45"
      + ":*.nu=38;2;56;46;44:*.py=38;2;56;46;44:*.rs=38;2;56;46;44"
      + ":*.ts=38;2;56;46;44:*.js=38;2;56;46;44:*.swift=38;2;56;46;44"
      + ":*.kt=38;2;56;46;44:*.go=38;2;56;46;44:*.c=38;2;56;46;44"
      + ":*.cpp=38;2;56;46;44:*.h=38;2;56;46;44"
    )
} else {
    # Deeper Magma — vivid colors for true black OLED background
    (
        "di=1;38;2;150;141;139"   # directories  — neutral.600 bold  (#968d8b)
      + ":fi=38;2;112;102;101"    # files        — neutral.500        (#706665)
      + ":ex=1;38;2;228;94;79"    # executables  — ember bold         (#e45e4f)
      + ":ln=38;2;255;137;120"    # symlinks     — primary.700        (#ff8978)
      + ":or=38;2;202;48;91"      # broken links — rose-red           (#ca305b)
      + ":pi=38;2;250;95;41"      # pipes        — orange             (#fa5f29)
      + ":so=38;2;250;95;41"      # sockets      — orange
      + ":bd=38;2;150;141;139"    # block dev    — neutral.600
      + ":cd=38;2;150;141;139"    # char dev     — neutral.600
      + ":su=1;38;2;202;48;91"    # setuid       — rose-red bold
      + ":sg=1;38;2;202;48;91"    # setgid       — rose-red bold
      + ":tw=1;38;2;150;141;139"  # sticky+write — neutral.600 bold
      + ":ow=1;38;2;150;141;139"  # other-write  — neutral.600 bold
      + ":*.tar=38;2;237;57;26:*.zip=38;2;237;57;26:*.gz=38;2;237;57;26"
      + ":*.xz=38;2;237;57;26:*.zst=38;2;237;57;26:*.bz2=38;2;237;57;26"
      + ":*.7z=38;2;237;57;26:*.rar=38;2;237;57;26"
      + ":*.png=38;2;250;95;41:*.jpg=38;2;250;95;41:*.jpeg=38;2;250;95;41"
      + ":*.gif=38;2;250;95;41:*.svg=38;2;250;95;41:*.webp=38;2;250;95;41"
      + ":*.mp4=38;2;228;94;79:*.mp3=38;2;228;94;79:*.mkv=38;2;228;94;79"
      + ":*.flac=38;2;228;94;79:*.wav=38;2;228;94;79"
      + ":*.nu=38;2;150;141;139:*.py=38;2;150;141;139:*.rs=38;2;150;141;139"
      + ":*.ts=38;2;150;141;139:*.js=38;2;150;141;139:*.swift=38;2;150;141;139"
      + ":*.kt=38;2;150;141;139:*.go=38;2;150;141;139:*.c=38;2;150;141;139"
      + ":*.cpp=38;2;150;141;139:*.h=38;2;150;141;139"
    )
}

# ---------------------------------------------------------------------------
# color_config — theme-aware data types and syntax shapes
# ---------------------------------------------------------------------------

$env.config.color_config = if $is_light {
    # ── Oxygenated Blood — dark text on paper ─────────────────────────────
    {
        separator:                  "#706665"
        leading_trailing_space_bg:  { attr: n }
        header:                     { fg: "#2b2220", attr: "b" }   # dark bold — visible on paper
        empty:                      "#968d8b"
        row_index:                  "#968d8b"
        hints:                      "#968d8b"

        bool:                       "#610101"
        int:                        "#382e2c"
        float:                      "#382e2c"
        filesize:                   "#7a281f"
        duration:                   "#7a281f"
        datetime:                   "#968d8b"
        range:                      "#4f4543"
        string:                     "#382e2c"
        nothing:                    "#968d8b"
        binary:                     "#968d8b"
        binary_null_char:           "#b7afad"
        binary_printable:           { fg: "#7a281f", attr: "b" }
        binary_whitespace:          "#968d8b"
        binary_ascii_other:         "#610101"
        binary_non_ascii:           { fg: "#000000", attr: "b" }
        cell-path:                  "#4f4543"
        record:                     "#382e2c"
        list:                       "#382e2c"
        closure:                    "#610101"
        glob:                       "#7a281f"
        block:                      "#382e2c"

        search_result:              { fg: "#faf3f2", bg: "#610101" }

        shape_binary:               { fg: "#610101", attr: "b" }
        shape_block:                { fg: "#610101", attr: "b" }
        shape_bool:                 "#610101"
        shape_closure:              { fg: "#610101", attr: "b" }
        shape_custom:               "#610101"
        shape_datetime:             { fg: "#7a281f", attr: "b" }
        shape_directory:            { fg: "#4f4543", attr: "b" }
        shape_external:             "#4f4543"
        shape_externalarg:          "#382e2c"
        shape_external_resolved:    { fg: "#b3392d", attr: "b" }
        shape_filepath:             "#7a281f"
        shape_flag:                 { fg: "#610101", attr: "b" }
        shape_float:                { fg: "#382e2c", attr: "b" }
        shape_glob_interpolation:   { fg: "#7a281f", attr: "b" }
        shape_globpattern:          { fg: "#7a281f", attr: "b" }
        shape_int:                  { fg: "#610101", attr: "b" }
        shape_internalcall:         { fg: "#610101", attr: "b" }
        shape_keyword:              { fg: "#610101", attr: "b" }
        shape_list:                 { fg: "#7a281f", attr: "b" }
        shape_literal:              "#4f4543"
        shape_match_pattern:        "#610101"
        shape_matching_brackets:    { attr: u }
        shape_nothing:              "#968d8b"
        shape_operator:             "#706665"
        shape_pipe:                 { fg: "#610101", attr: "b" }
        shape_range:                { fg: "#382e2c", attr: "b" }
        shape_record:               { fg: "#7a281f", attr: "b" }
        shape_redirection:          { fg: "#610101", attr: "b" }
        shape_signature:            { fg: "#610101", attr: "b" }
        shape_string:               "#7a281f"
        shape_string_interpolation: { fg: "#610101", attr: "b" }
        shape_table:                { fg: "#610101", attr: "b" }
        shape_variable:             "#610101"
        shape_vardecl:              { fg: "#610101", attr: "b" }
        shape_raw_string:           "#7a281f"
        shape_garbage:              { fg: "#000000", bg: "#988c8a", attr: "bi" }
    }
} else {
    # ── Deeper Magma — warm light text on true black ───────────────────────
    {
        separator:                  "#4f4543"
        leading_trailing_space_bg:  { attr: n }
        header:                     { fg: "#faf3f2", attr: "b" }
        empty:                      "#706665"
        row_index:                  "#706665"
        hints:                      "#4f4543"

        bool:                       "#e45e4f"
        int:                        "#dad2d1"
        float:                      "#dad2d1"
        filesize:                   "#fa5f29"
        duration:                   "#fa5f29"
        datetime:                   "#706665"
        range:                      "#b7afad"
        string:                     "#b7afad"
        nothing:                    "#706665"
        binary:                     "#706665"
        binary_null_char:           "#4f4543"
        binary_printable:           { fg: "#fa5f29", attr: "b" }
        binary_whitespace:          "#706665"
        binary_ascii_other:         "#ed391a"
        binary_non_ascii:           { fg: "#ffffff", attr: "b" }
        cell-path:                  "#b7afad"
        record:                     "#b7afad"
        list:                       "#b7afad"
        closure:                    "#e45e4f"
        glob:                       "#fa5f29"
        block:                      "#b7afad"

        search_result:              { fg: "#faf3f2", bg: "#b3392d" }

        shape_binary:               { fg: "#ed391a", attr: "b" }
        shape_block:                { fg: "#e45e4f", attr: "b" }
        shape_bool:                 "#e45e4f"
        shape_closure:              { fg: "#e45e4f", attr: "b" }
        shape_custom:               "#e45e4f"
        shape_datetime:             { fg: "#ca305b", attr: "b" }
        shape_directory:            { fg: "#ed391a", attr: "b" }
        shape_external:             "#b7afad"
        shape_externalarg:          "#dad2d1"
        shape_external_resolved:    { fg: "#ff8978", attr: "b" }
        shape_filepath:             "#fa5f29"
        shape_flag:                 { fg: "#ca305b", attr: "b" }
        shape_float:                { fg: "#dad2d1", attr: "b" }
        shape_glob_interpolation:   { fg: "#fa5f29", attr: "b" }
        shape_globpattern:          { fg: "#fa5f29", attr: "b" }
        shape_int:                  { fg: "#ed391a", attr: "b" }
        shape_internalcall:         { fg: "#e45e4f", attr: "b" }
        shape_keyword:              { fg: "#e45e4f", attr: "b" }
        shape_list:                 { fg: "#fa5f29", attr: "b" }
        shape_literal:              "#b7afad"
        shape_match_pattern:        "#ed391a"
        shape_matching_brackets:    { attr: u }
        shape_nothing:              "#706665"
        shape_operator:             "#968d8b"
        shape_pipe:                 { fg: "#e45e4f", attr: "b" }
        shape_range:                { fg: "#dad2d1", attr: "b" }
        shape_record:               { fg: "#fa5f29", attr: "b" }
        shape_redirection:          { fg: "#e45e4f", attr: "b" }
        shape_signature:            { fg: "#e45e4f", attr: "b" }
        shape_string:               "#fa5f29"
        shape_string_interpolation: { fg: "#ed391a", attr: "b" }
        shape_table:                { fg: "#ed391a", attr: "b" }
        shape_variable:             "#ca305b"
        shape_vardecl:              { fg: "#ca305b", attr: "b" }
        shape_raw_string:           "#fa5f29"
        shape_garbage:              { fg: "#ffffff", bg: "#988c8a", attr: "bi" }
    }
}

# ---------------------------------------------------------------------------
# menus — theme-aware selection colors
# ---------------------------------------------------------------------------

let menu_sel = if $is_light {
    { fg: "#faf3f2", bg: "#610101" }   # white on blood
} else {
    { fg: "#faf3f2", bg: "#b3392d" }   # white on ember-sel
}

let menu_match = if $is_light {
    { fg: "#610101", attr: "b" }
} else {
    { fg: "#ff8978", attr: "b" }
}

$env.config.menus = [
    {
        name: completion_menu
        only_buffer_difference: false
        marker: "  "
        type: { layout: columnar, columns: 4, col_width: 20, col_padding: 2 }
        style: {
            text:                (if $is_light { "#211817" } else { "#dad2d1" })        # darker for readability
            selected_text:       $menu_sel
            description_text:    (if $is_light { "#706665" } else { "#968d8b" })       # more readable
            match_text:          $menu_match
            selected_match_text: { fg: "#ffffff", attr: "b" }
        }
    }
    {
        name: history_menu
        only_buffer_difference: true
        marker: "  "
        type: { layout: list, page_size: 10 }
        style: {
            text:             (if $is_light { "#211817" } else { "#dad2d1" })
            selected_text:    $menu_sel
            description_text: (if $is_light { "#706665" } else { "#968d8b" })
        }
    }
    {
        name: help_menu
        only_buffer_difference: true
        marker: "  "
        type: { layout: description, columns: 4, col_width: 20, col_padding: 2, selection_rows: 4, description_rows: 10 }
        style: {
            text:                (if $is_light { "#211817" } else { "#dad2d1" })
            selected_text:       $menu_sel
            description_text:    (if $is_light { "#706665" } else { "#968d8b" })
            match_text:          $menu_match
            selected_match_text: { fg: "#ffffff", attr: "b" }
        }
    }
]

# ---------------------------------------------------------------------------
# Editor
# ---------------------------------------------------------------------------

$env.config.buffer_editor = "micro"

# ---------------------------------------------------------------------------
# Cursor shape — DISABLED (let Konsole handle cursor rendering)
# ---------------------------------------------------------------------------
# nushell cursor config conflicts with terminal cursor; Konsole manages it
# $env.config.cursor_shape = {
#     emacs:     block
#     vi_insert: line
#     vi_normal: block
# }

# ---------------------------------------------------------------------------
# Keybindings
# ---------------------------------------------------------------------------

# Append to nushell defaults — do NOT replace the list, otherwise the default
# Tab completion binding (and Ctrl+R history, Ctrl+Z, …) is lost.
$env.config.keybindings = ($env.config.keybindings | append [
    {
        name: redo
        modifier: control_shift
        keycode: char_z
        mode: emacs
        event: { edit: Redo }
    }
    {
        name: history_up
        modifier: alt
        keycode: up
        mode: emacs
        event: { send: Up }
    }
    {
        name: history_down
        modifier: alt
        keycode: down
        mode: emacs
        event: { send: Down }
    }
    {
        name: cut_to_end
        modifier: control
        keycode: char_k
        mode: emacs
        event: { edit: KillLine }
    }
    {
        name: yank
        modifier: control
        keycode: char_y
        mode: emacs
        event: { edit: PasteCutBufferBefore }
    }
])

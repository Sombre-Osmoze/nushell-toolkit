# userhost.widget.nu — "user@host" shown only in SSH sessions.
#
# A local shell renders nothing; an SSH session renders the remote identity so
# you can tell at a glance which machine the prompt belongs to.

export module userhost_widget {
    # sshd sets SSH_CONNECTION / SSH_CLIENT / SSH_TTY in remote sessions only.
    export def is_needed []: nothing -> bool {
        ('SSH_CONNECTION' in $env) or ('SSH_TTY' in $env) or ('SSH_CLIENT' in $env)
    }

    export def left_prompt []: nothing -> string {
        let user = $env.USER
        let host = (hostname)
        # ember bold — a distinct "remote session" marker.
        $"(ansi { fg: '#e45e4f' attr: 'b' })($user)@($host)(ansi reset)"
    }
}

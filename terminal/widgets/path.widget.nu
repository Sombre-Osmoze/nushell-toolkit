
export module path_widget {
    export def is_needed [] {
        true # TODO: Support when file/directory has been deleted
    }

    export def letft_prompt []: nothing -> string {
        mut home = ""
        try {
            if $nu.os-info.name == "windows" {
                $home = $env.USERPROFILE
            } else {
                $home = $env.HOME
            }
        }

		let text = if ($env.PWD == $home) {
			"~"
		} else {
			$env.PWD | path basename
		}

        let path_segment = if (is-admin) {
            $"(ansi { fg: '#ff8978' attr: 'b' })($text)"
        } else {
            $"(ansi { fg: '#968d8b' attr: 'b' })($text)"
        }
        $path_segment
    }
}

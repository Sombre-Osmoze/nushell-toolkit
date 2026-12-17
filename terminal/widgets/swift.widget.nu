
export module swift_widget {
    export def is_needed [tree: list<path>]: nothing -> bool {
        let packages = $tree | each { |dir|
            let pkg = ($dir | path join "Package.swift")
            if ($pkg | path exists) { $dir }
        } | compact
        $packages | is-not-empty
    }

    export def left_prompt [tree: list<path>]: nothing -> string {
        let root = $tree | each { |dir|
            let pkg = ($dir | path join "Package.swift")
            if ($pkg | path exists) { $dir }
        } | compact | first
        let name = $root | path basename
        $"(ansi { fg: '#ed391a' }) ($name)(ansi reset)"
    }
}

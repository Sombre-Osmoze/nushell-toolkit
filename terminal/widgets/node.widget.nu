export module node_widget {

    # Directories in the tree that contain a package.json
    def "node folders" [tree: list<path>] {
        $tree | each { |dir|
            let pkg = ($dir | path join 'package.json')
            if ($pkg | path exists) { $dir }
        } | compact
    }

    export def is_needed [tree: list<path>]: nothing -> bool {
        node folders $tree | is-not-empty
    }

    export def left_prompt [tree: list<path>]: nothing -> string {
        let pkgDir = (node folders $tree | first)
        let pkg = (open ($pkgDir | path join 'package.json'))
        let name = try { $pkg | get name } catch { $pkgDir | path basename }
        $"project: ($name)"
    }

}

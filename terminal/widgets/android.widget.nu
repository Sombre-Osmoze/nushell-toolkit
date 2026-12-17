export module android_widget {
    export def is_needed [tree: list<path>]: nothing -> bool {
        let gradle_files = $tree | each { |dir|
            let build_gradle = ($dir | path join "build.gradle")
            let build_gradle_kts = ($dir | path join "build.gradle.kts")
            if (($build_gradle | path exists) or ($build_gradle_kts | path exists)) { $dir }
        } | compact
        $gradle_files | is-not-empty
    }

    export def left_prompt [tree: list<path>]: nothing -> string {
        let root = $tree | each { |dir|
            let build_gradle = ($dir | path join "build.gradle")
            let build_gradle_kts = ($dir | path join "build.gradle.kts")
            if (($build_gradle | path exists) or ($build_gradle_kts | path exists)) { $dir }
        } | compact | first
        let name = $root | path basename
        $"(ansi { fg: '#ed391a' }) ($name)(ansi reset)"
    }
}

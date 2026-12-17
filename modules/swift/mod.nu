# swift.nu — Swift Package Manager helpers

export-env {
    # Walk UP from PWD to find the nearest Package.swift root
    mut dir = $env.PWD
    mut found = null
    loop {
        if ($dir | path join "Package.swift" | path exists) {
            $found = $dir
        }
        let parent = ($dir | path dirname)
        if $parent == $dir { break }  # filesystem root
        $dir = $parent
    }
    if $found != null {
        $env.SWIFT_PROJECT_ROOT = $found
    }
}

# Derive a unique, stable build path for the current project.
# Uses the git per-worktree gitdir as ID source, so two worktrees
# with the same basename get distinct cache directories.
def build-path []: nothing -> string {
    let name = $env.SWIFT_PROJECT_ROOT | path basename
    let id = try {
        ^git -C $env.SWIFT_PROJECT_ROOT rev-parse --absolute-git-dir
            | str trim
            | hash md5
            | str substring 0..8
    } catch {
        # Not a git repo — fall back to hashing the full path
        $env.SWIFT_PROJECT_ROOT | hash md5 | str substring 0..8
    }
    $env.XDG_CACHE_HOME | path join "swift-build" $"($name)-($id)"
}

# Completion: list executable targets from the package manifest
def "nu-complete swift-run" []: nothing -> list<string> {
    try {
        ^swift package dump-package --package-path $env.SWIFT_PROJECT_ROOT
            | from json
            | get targets
            | where type == "executable"
            | get name
    } catch { [] }
}

# Build the Swift package
export def build [
    --release (-r)  # Build in release configuration
    --jobs (-j): int  # Parallel jobs (default: all cores)
] {
    let path = (build-path)
    let j = $jobs | default (^nproc | into int)
    mut args = ["build", "--build-path", $path, "-j", ($j | into string)]
    if $release { $args = ($args | append ["-c", "release"]) }
    print $"(ansi cyan)󰏗 Building(ansi reset) ($env.SWIFT_PROJECT_ROOT | path basename) → ($path) -j ($j)"
    mold --run swift ...$args
}

# Run an executable target
export def run [
    target?: string@"nu-complete swift-run"  # Executable target to run
    --release (-r)                            # Run in release configuration
    --jobs (-j): int                          # Parallel jobs for the build step
    ...rest: string                           # Arguments forwarded to the executable
] {
    let path = (build-path)
    let j = $jobs | default (^nproc | into int)
    mut args = ["run", "--build-path", $path, "-j", ($j | into string)]
    if $release { $args = ($args | append ["-c", "release"]) }
    if $target != null { $args = ($args | append $target) }
    # -- separates SwiftPM flags from the executable's own arguments
    if not ($rest | is-empty) { $args = ($args | append ["--"] | append $rest) }
    mold --run swift ...$args
}

# Run the test suite
export def test [
    --release (-r)         # Test in release configuration
    --filter (-f): string  # Filter tests by name
    --jobs (-j): int       # Parallel jobs (default: all cores)
] {
    let path = (build-path)
    let j = $jobs | default (^nproc | into int)
    mut args = ["test", "--build-path", $path, "-j", ($j | into string)]
    if $release { $args = ($args | append ["-c", "release"]) }
    if $filter != null { $args = ($args | append ["--filter", $filter]) }
    mold --run swift ...$args
}

# Clean the build artifacts for this package
export def clean [] {
    let path = (build-path)
    if ($path | path exists) {
        print $"(ansi yellow)󰃢 Cleaning(ansi reset) ($path)"
        rm -rf $path
    } else {
        print $"(ansi dim)Nothing to clean at ($path)(ansi reset)"
    }
}

# Remove stale build caches whose source roots no longer exist on disk.
# Useful after deleting or moving worktrees.
export def sweep [] {
    let base = $env.XDG_CACHE_HOME | path join "swift-build"
    if not ($base | path exists) {
        print $"(ansi dim)No swift-build cache at ($base)(ansi reset)"
        return
    }
    ls $base
        | where type == dir
        | each { |entry|
            let manifest = $entry.name | path join "workspace-state.json"
            if not ($manifest | path exists) { return }
            let source = (
                open $manifest
                    | get object?.workspace?.path?
                    | default ""
            )
            if $source == "" or not ($source | path exists) {
                print $"(ansi yellow)Sweeping(ansi reset) ($entry.name)"
                rm -rf $entry.name
            }
        }
    print $"(ansi green)Sweep complete(ansi reset)"
}

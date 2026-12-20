# completions/opencode.nu

# List OpenCode sessions as `value` (id) + `description` (title) pairs
def "nu-complete opencode sessions" [] {
    ^opencode api get /api/session
    | from json
    | get data
    | each { |s| { value: $s.id, description: $s.title } }
}

# Global `opencode run` flag completions
export extern "opencode run" [
    --session(-s): string@"nu-complete opencode sessions"  # Session ID to continue
]

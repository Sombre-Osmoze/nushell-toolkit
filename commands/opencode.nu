use std/log

module automations {

    # Generate a commit message for the staged changes (commit-msg-writer agent)
    export def "automations commit" [
        --session(-s): string@"nu-complete opencode sessions"  # Continue an existing session ID
        --continue(-c)                  # Continue the last session
        --prompt(-p): string = "Write a commit message for my staged changes"
    ] {
        if $continue {
            opencode run --continue --agent commit-msg-writer $prompt
        } else if ($session != null) {
            opencode run --session $session --agent commit-msg-writer $prompt
        } else {
            opencode run --agent commit-msg-writer $prompt
        }
    }

    # Write tests for a subject using the junior-dev agent
    export def "automations write-tests" [
        subject: string                 # What to write tests for
        --session(-s): string@"nu-complete opencode sessions"  # Continue an existing session ID
        --continue(-c)                  # Continue the last session
    ] {
        if $continue {
            opencode run --continue --agent junior-dev $"Write tests for ($subject)"
        } else if ($session != null) {
            opencode run --session $session --agent junior-dev $"Write tests for ($subject)"
        } else {
            opencode run --agent junior-dev $"Write tests for ($subject)"
        }
    }

    # Critical review of the current diff (review agent, read-only)
    export def "automations review" [
        --session(-s): string@"nu-complete opencode sessions"  # Continue an existing session ID
        --continue(-c)                  # Continue the last session
    ] {
        if $continue {
            opencode run --continue --agent review "Review the current diff"
        } else if ($session != null) {
            opencode run --session $session --agent review "Review the current diff"
        } else {
            opencode run --agent review "Review the current diff"
        }
    }

    # Summarize what's new upstream (commits you don't have yet)
    export def "automations news" [
        --ref(-r): string = "@{upstream}"  # Upstream ref to summarize against
        --session(-s): string@"nu-complete opencode sessions"  # Continue an existing session ID
        --continue(-c)                  # Continue the last session
    ] {
        let prompt = $"Run git fetch --all, then summarize what changed upstream (git log HEAD..($ref)): group into features, fixes, and breaking changes, and flag anything affecting my local work."
        if $continue {
            opencode run --continue --agent build $prompt
        } else if ($session != null) {
            opencode run --session $session --agent build $prompt
        } else {
            opencode run --agent build $prompt
        }
    }

    # Pull and summarize upstream news in a background job
    export def "automations pull" [
        ...args  # extra git pull args
    ] {
        git pull ...$args
        job spawn --description "upstream news" {
            opencode run --agent build "Run git fetch --all, then summarize what changed upstream (git log HEAD..@{upstream}): group into features, fixes, and breaking changes, and flag anything affecting my local work."
        }
    }

    # Bisect to find the commit that introduced a bug
    export def "automations bisect" [
        error: string                 # The bug/error description
        repro: string                 # Small text: how to reproduce / context
        --good(-g): string            # Known-good commit (optional)
        --session(-s): string@"nu-complete opencode sessions"  # Continue an existing session ID
        --continue(-c)                # Continue the last session
    ] {
        let prompt = $"Track down the commit that introduced this bug: ($error). Reproduction/context: ($repro). Write a small test/check command that detects it (exit non-zero when the bug is present, zero when absent), then run git bisect to find the introducing commit. Use ($good) as the known-good commit if provided, otherwise ask me for it."
        if $continue {
            opencode run --continue --agent build $prompt
        } else if ($session != null) {
            opencode run --session $session --agent build $prompt
        } else {
            opencode run --agent build $prompt
        }
    }

}

use automations *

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

}

use automations *

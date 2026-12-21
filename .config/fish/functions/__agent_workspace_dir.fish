# Agent workspace of the current checkout, falling back to the main checkout
# when inside a linked worktree.
function __agent_workspace_dir
    set -l top (git rev-parse --show-toplevel 2>/dev/null); or set top $PWD
    set -l common (git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)
    for root in $top (path dirname -- $common)
        if test -d $root/.agent-workspace
            echo $root/.agent-workspace
            return
        end
    end
    return 1
end

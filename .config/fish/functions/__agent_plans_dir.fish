# Plans directory of the agent workspace, looked up from the current checkout,
# then from the main checkout when inside a linked worktree.
function __agent_plans_dir
    set -l top (git rev-parse --show-toplevel 2>/dev/null); or set top $PWD
    set -l common (git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)
    for root in $top (path dirname -- $common)
        if test -d $root/.agent-workspace/plans
            echo $root/.agent-workspace/plans
            return
        end
    end
    return 1
end

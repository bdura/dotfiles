function __cip_plans
    set -l dir (__agent_plans_dir); or return
    for index in $dir/*/index.md
        set -l tasks (string match -r -- '^- \[[ x]\]' <$index)
        set -l done (string match -- '- [x]' $tasks)
        set -l title (string replace -rf -- '^# ' '' <$index)[1]
        printf '%s\t%s/%s · %s\n' (path basename (path dirname $index)) (count $done) (count $tasks) "$title"
    end
end

complete -c cip -f
complete -c cip -n "test (count (commandline -xpc)) -eq 1" -a "(__cip_plans)"

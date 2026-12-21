function __cip_plans
    set -l dir (__agent_workspace_dir)/plans; or return
    test -d $dir; or return
    for index in $dir/*/index.md
        set -l plan (path dirname $index)
        set -l total (count $plan/tasks/*.md)
        set -l done 0
        set -l in_list 0
        while read -l line
            switch $line
                case '## Task list'
                    set in_list 1
                case '## *'
                    set in_list 0
                case '- [x]*'
                    test $in_list -eq 1; and set done (math $done + 1)
            end
        end <$index
        set -l title (string replace -rf -- '^# ' '' <$index)[1]
        printf '%s\t%s/%s · %s\n' (path basename $plan) $done $total "$title"
    end
end

complete -c cip -f
complete -c cip -n "test (count (commandline -xpc)) -eq 1" -a "(__cip_plans)"

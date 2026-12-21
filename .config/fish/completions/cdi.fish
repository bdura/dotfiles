# True until a positional argument has been given.
function __cdi_no_idea
    set -l args (commandline -xpc)[2..]
    not string match -qv -- '-*' $args
end

complete -c cdi -f
complete -c cdi -s f -l fable -d "Use the Fable model"
complete -c cdi -n __cdi_no_idea -a "(__agent_index_entries ideas)"

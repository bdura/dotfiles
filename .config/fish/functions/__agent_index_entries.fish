# Entries of a workspace folder's index.md, as `slug<TAB>description` lines.
# Entries are either markdown links (`[slug](path)`) or wiki links (`[[slug]]`).
# Only the first line of a wrapped entry is kept, with bold markers removed.
function __agent_index_entries -a folder
    set -l dir (__agent_workspace_dir); or return
    test -f $dir/$folder/index.md; or return
    string replace -rf -- '^- \[\[?([^\]]+)\]\]?(?:\([^)]*\))?\s*(?:—|-|:)?\s*' '$1\t' <$dir/$folder/index.md |
        string replace -a -- '**' ''
end

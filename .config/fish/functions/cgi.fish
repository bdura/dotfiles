function cgi -d "Grill the design of a workspace idea in Claude Code"
    argparse -N1 -X1 f/fable -- $argv; or return
    set -l model
    set -q _flag_fable; and set model --model fable
    claude $model "Let's work on idea $argv[1]. /grill-me about the design"
end

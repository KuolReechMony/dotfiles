function tmux --description "tmux, plus 'tmux <dir>' and 'tmux z <query>' for project sessions"
    # tmux dev-default -> ~/Documents/dev
    if test "$argv" = dev-default
        set argv ~/Documents/dev
    end

    # tmux z foo -> look the folder up with zoxide
    if test "$argv[1]" = z; and test (count $argv) -gt 1
        set -l match (zoxide query -- $argv[2..])
        or return
        set argv $match
    end

    # Anything that isn't a single existing directory goes to the real tmux
    if test (count $argv) -ne 1; or not test -d "$argv[1]"
        command tmux $argv
        return
    end

    set -l dir (path resolve -- $argv[1])

    # Name the session after the folder (tmux doesn't allow . or : in names)
    set -l name (path basename -- $dir | string replace -ra '[.:]' _)

    # Same folder name, different path? Add the parent folder to the name
    if command tmux has-session -t "=$name" 2>/dev/null
        set -l existing (command tmux display-message -p -t "=$name:" '#{session_path}')
        if test "$existing" != "$dir"
            set -l parent (path dirname -- $dir | path basename | string replace -ra '[.:]' _)
            set name "$parent-$name"
        end
    end

    # Create the session only if it doesn't exist yet
    if not command tmux has-session -t "=$name" 2>/dev/null
        command tmux new-session -d -s "$name" -n nvim -c "$dir"
        or return
        command tmux new-window -d -a -t "=$name:nvim" -n fish -c "$dir"
        command tmux new-window -d -a -t "=$name:fish" -n git -c "$dir"

        command tmux send-keys -t "=$name:nvim" nvim Enter
        command tmux send-keys -t "=$name:git"
    end

    # Inside tmux you have to switch; outside you attach
    if set -q TMUX
        command tmux switch-client -t "=$name"
    else
        command tmux attach-session -t "=$name"
    end
end

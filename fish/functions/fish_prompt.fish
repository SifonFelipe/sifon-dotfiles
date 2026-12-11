function fish_prompt
    set -l last_status $status
    set -l line e3242b    # frame
    set -l dim 555555

    # ~/full/path, like Kali
    set -l cwd (string replace -r "^$HOME" "~" -- $PWD)

    echo

    # ┌──(user㉿host)-[~/path]  branch
    set_color $line
    echo -n "┌──("
    set_color ffffff -o
    echo -n "$USER㉿"(prompt_hostname)
    set_color normal
    set_color $line
    echo -n ")-["
    set_color d6d6d6 -o
    echo -n $cwd
    set_color normal
    set_color $line
    echo -n "]"

    set -l git_branch (command git rev-parse --abbrev-ref HEAD 2>/dev/null)
    if test -n "$git_branch"
        set_color $dim
        echo -n "  $git_branch"
    end

    echo

    # └─$   (shows the exit code in bright red when the last command failed)
    set_color $line
    echo -n "└─"
    if test $last_status -ne 0
        set_color ff3b3b -o
        echo -n "[$last_status]"
    end
    if fish_is_root_user
        set_color ff3b3b -o
        echo -n "# "
    else
        set_color $line -o
        echo -n "\$ "
    end

    set_color normal
end

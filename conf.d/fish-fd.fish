function _fish_fd_find --wraps fd
    if set -q fd_params; and test -n "$fd_params"
        set -l params (string split ' ' -- $fd_params)
        command fd $params $argv
    else
        command fd --hidden \
            --follow \
            --exclude .git \
            $argv
    end
end

function _fish_fd_uninstall --on-event fish-fd_uninstall
    functions --erase _fish_fd_find
    functions --erase rfind find fda fdd fde fdf fdx
end

status is-interactive; or return
test "$TERM" = dumb; and return

if not command -q fd
    echo "fish-fd: fd is not installed" >&2
    return
end

if command -q find
    alias rfind (command -v find)
end
alias find _fish_fd_find

alias fda _fish_fd_fda # Find all files
alias fdd _fish_fd_fdd # Find directories only
alias fde _fish_fd_fde # Find files by extension
alias fdf _fish_fd_fdf # Find regular files only
alias fdx _fish_fd_fdx # Find executable files only

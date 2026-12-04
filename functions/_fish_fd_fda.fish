function _fish_fd_fda --wraps _fish_fd_find --description "Find all files"
    _fish_fd_find --no-ignore $argv
end

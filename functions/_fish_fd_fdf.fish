function _fish_fd_fdf --wraps _fish_fd_find --description "Find regular files only"
    _fish_fd_find --type f $argv
end

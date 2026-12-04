function _fish_fd_fdx --wraps _fish_fd_find --description "Find executable files only"
    _fish_fd_find --type x $argv
end

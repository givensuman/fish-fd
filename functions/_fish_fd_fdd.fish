function _fish_fd_fdd --wraps _fish_fd_find --description "Find directories only"
    _fish_fd_find --type d $argv
end

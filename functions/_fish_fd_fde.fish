function _fish_fd_fde --wraps _fish_fd_find --description "Find files by extension"
    _fish_fd_find --extension $argv
end

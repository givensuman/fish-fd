set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

# Stand-ins that print how they were called, so no real tools are needed
for tool in fd
    printf '#!/bin/sh\necho "%s $*"\n' $tool >$tmp/bin/$tool
    chmod +x $tmp/bin/$tool
end
set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-fd.fish
        $argv" 2>&1
end


@test "an update event leaves the plugin loaded" "$(run 'emit fish-fd_update; functions -q fda; and echo yes')" = yes
@test "find runs fd" "$(run 'set -g fd_params --mine; find x')" = "fd --mine x"
@test "uninstall leaves the user's own fd function" "$(run 'function fd; end; emit fish-fd_uninstall; functions -q fd; and echo kept')" = kept

@test "uninstall removes what the plugin defined" "$(run 'emit fish-fd_uninstall; for f in find rfind fda fdd fde fdf fdx; functions -q $f; and echo $f; end' | string join ' ')" = ""

@test "non-interactive shells keep the real find" "$(env HOME=$tmp/home fish --no-config -c "source $root/conf.d/fish-fd.fish; functions find | string match -q '*_fish_fd_*'; or echo untouched")" = untouched

command rm -rf -- $tmp

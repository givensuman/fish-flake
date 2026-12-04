set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

# Stand-ins that print how they were called, so no real tools are needed
for tool in nix direnv
    printf '#!/bin/sh\necho "%s $*"\n' $tool >$tmp/bin/$tool
    chmod +x $tmp/bin/$tool
end
set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-flake.fish
        $argv" 2>&1
end


@test "an update event leaves the plugin loaded" "$(run 'emit fish-flake_update; functions -q flake; and echo yes')" = yes
@test "flake update runs nix flake update" "$(run 'flake update')" = "nix flake update"
@test "flake update keeps the plugin loaded" "$(run 'flake update >/dev/null; functions -q flake; and echo yes')" = yes
@test "an unknown subcommand fails" "$(run 'flake bogus >/dev/null; echo $status')" = 1
@test "completions load for flake" "$(run 'set -p fish_complete_path $root/completions; complete -C"flake upd" | string split -f1 \t')" = update

@test "uninstall removes what the plugin defined" "$(run 'emit fish-flake_uninstall; for f in flake _fish_flake; functions -q $f; and echo $f; end' | string join ' ')" = ""

command rm -rf -- $tmp

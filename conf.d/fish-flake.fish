function _fish_flake
    set -l cmd $argv[1]
    set -e argv[1]

    switch "$cmd"
        case init
            _fish_flake_init $argv
        case update
            _fish_flake_update $argv
        case status
            _fish_flake_status
        case clean
            _fish_flake_clean
        case list
            _fish_flake_list
        case "*"
            echo (set_color red) "unknown command. try one of:"
            echo (set_color red) "init | update | status | clean | list"
            return 1
    end
end

alias flake _fish_flake

function _fish_flake_uninstall --on-event fish-flake_uninstall
    functions --erase \
        flake \
        _fish_flake \
        _fish_flake_init \
        _fish_flake_update \
        _fish_flake_status \
        _fish_flake_clean \
        _fish_flake_list
end

if status is-interactive; and not command -q nix
    echo "fish-flake: nix is not installed" >&2
end

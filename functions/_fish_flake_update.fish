function _fish_flake_update --argument-names "nix flake update [...args]" --description "Update the lock file and reload the workspace"
    nix flake update $argv

    if type -q direnv; and test -f .envrc
        direnv reload
    end
end

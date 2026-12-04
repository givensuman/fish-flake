function _fish_flake_list --description "List the packages in the default devShell"
    if not test -f flake.nix
        echo (set_color yellow) "no flake.nix in current directory"
        return 2
    end

    set -l sys (nix eval --raw --impure --expr builtins.currentSystem 2>/dev/null)

    # mkShell puts `packages` in nativeBuildInputs
    set -l json (nix eval --json ".#devShells.$sys.default" \
        --apply 'shell: map (p: p.name or (toString p)) ((shell.nativeBuildInputs or [ ]) ++ (shell.buildInputs or [ ]))' 2>/dev/null)

    if test -z "$json"
        echo (set_color red) "no devShell found in flake.nix"
        return 1
    end

    echo $json \
        | string match -a -r '"[^"]+"' \
        | string trim -c '"' \
        | string replace -r '^.*/[a-z0-9]{32}-' ''
end

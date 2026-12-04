![fish-flake logo](./assets/logo.png)

# fish-flake

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-flake
```

## Usage

### `flake init`

Initialize a flake in the current directory.

```fish
flake init                               # uses $flake_default
flake init python                        # uses "$flake_default_repository#python"
flake init github:nixos/templates#python # uses this template
```

### `flake update`

Update the lock file and reload the workspace. Arguments are passed to `nix flake update`.

### `flake status`

Show the status of the current workspace.

### `flake list`

List the packages in the default devShell.

### `flake clean`

Delete the `.direnv` cache and run `nix-collect-garbage --delete-older-than 7d`.

### Prompt indicator

You can show in your prompt whether you are in a workspace. This is an example for [hydro](https://github.com/jorgebucaran/hydro) with [Nerd Fonts](https://www.nerdfonts.com/):

```fish
set --local symbol " "
if set -q DIRENV_DIR; and test -f flake.nix
  set --local symbol "$symbol  "
end

set --global hydro_symbol_prompt "$symbol"
```

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `flake_default` | Template used when `init` has no argument | `github:nixos/templates#utils-generic` |
| `flake_default_repository` | Repository used when `init` gets only a template name | `github:nixos/templates` |

See [givensuman/nix-templates](https://github.com/givensuman/nix-templates) for another set of templates.

## Requirements

Requires `nix` with `experimental-features = nix-command flakes`. `direnv` is optional but recommended.

## License

[MIT](./LICENSE)

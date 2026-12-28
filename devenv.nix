{ ... }: {
  imports = [
    ./nix/devenv/hooks.nix
    ./nix/devenv/languages.nix
    ./nix/devenv/packages.nix
    ./nix/devenv/scripts.nix
    ./nix/devenv/shell.nix
    ./nix/devenv/tauri.nix
    ./nix/devenv/skills.nix
  ];
}

{ ... }: {
  imports = [
    ./devenv/hooks.nix
    ./devenv/languages.nix
    ./devenv/packages.nix
    ./devenv/scripts.nix
    ./devenv/shell.nix
    ./devenv/tauri.nix
    ./devenv/skills.nix
  ];
}

{ inputs, ... }:
{
  imports = [ inputs.amphiskills.devenvModules.default ];

  amphiskills = {
    enable = true;
    skills = [
      # nix
      "devenv-project"
      "nix-language"
      "nixos-coding-agents"
      "nix-workflow"
      "nixos-wiki"
      "devenv-setup"

      # tauri
      "tauri-architecture"
      "tauri-frontend"
      "tauri-plugins"
      "tauri-rust"
      "tauri-security"
      "tauri-setup"
      "tauri-testing"
    ];
    targets = [
      ".agents/skills"
      ".claude/skills"
    ];
    mode = "symlink";
  };
}

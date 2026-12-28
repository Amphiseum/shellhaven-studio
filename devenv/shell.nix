{ pkgs, ... }:
{
  delta.enable = true;

  enterShell = ''
    vscode-merge-settings "$DEVENV_ROOT"
    sync-agent-links
  '';

  packages = with pkgs; [
    fd
    tldr
    eza
    bottom
    git-graph
    hyperfine
  ];
}

{ pkgs, ... }:
{
  delta.enable = true;

  enterShell = ''
    vscode-merge-settings "$DEVENV_ROOT"
    sync-agent-links
    sync-deps || echo "Warning: sync-deps failed; run 'sync-deps' manually once resolved." >&2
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

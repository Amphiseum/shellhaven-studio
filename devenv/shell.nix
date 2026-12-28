{ pkgs, ... }:
{
  delta.enable = true;

  enterShell = ''
    vscode-merge-settings "$DEVENV_ROOT"
    sync-agent-links
    if [ ! -x "$DEVENV_ROOT/node_modules/.bin/prettier" ]; then
      echo "Installing npm dependencies..."
      npm ci --no-audit --no-fund 2>/dev/null || npm install --no-audit --no-fund
    fi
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

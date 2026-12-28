{ ... }:
{
  scripts = {
    # agents
    sync-agent-links = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/agents/sync-claude-links.nu" "$DEVENV_ROOT"
      '';
      description = "Sync relative skill symlinks for repo-local skills into .claude/skills";
    };

    sync-agents = {
      exec = ''
        sync-amphiskills "$@"
        sync-agent-links
      '';
      description = "Sync Nix-managed amphiskills and link repo-local skills into .claude/skills";
    };

    # devbox, devcontainer, and vscode
    vscode-merge-settings = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devcontainer/merge-vscode-settings.nu" "''${1:-$DEVENV_ROOT}"
      '';
      description = "Merge .vscode/settings.d/*.json into .vscode/settings.json";
    };

    devcontainer-link-tools = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devcontainer/link-devenv-tools.nu" "''${1:-$DEVENV_ROOT}"
      '';
      description = "Symlink devenv binaries into /usr/local/bin inside the devcontainer";
    };

    vscode-install-extensions = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devcontainer/install-vscode-extensions.nu" "''${1:-$DEVENV_ROOT}"
      '';
      description = "Install required VS Code extensions";
    };

    devcontainer-sync = {
      exec = ''
        vscode-merge-settings "$@"
        sync-agents
        devcontainer-link-tools "$@"
        vscode-install-extensions "$@"
      '';
      description = "Run all devcontainer, agent skills, and VS Code sync steps";
    };

    devbox-init = {
      exec = ''
        vscode-merge-settings "$DEVENV_ROOT"
        sync-agents --force
        if [ ! -d "$DEVENV_ROOT/node_modules" ]; then
          npm install
        fi
        if [ -n "''${DEVCONTAINER:-}" ]; then
          devcontainer-link-tools "$DEVENV_ROOT"
          vscode-install-extensions "$DEVENV_ROOT"
        fi
      '';
      description = "Initial devbox setup: VS Code settings, agent skills, npm deps, and devcontainer tools";
    };

    # proj and devenv
    devenv-clean = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devenv/clean.nu" "$@"
      '';
      description = "Remove .devenv and .direnv directories";
    };

    proj-fmt = {
      exec = ''
        cargo fmt --all
        tombi format
        nixfmt .
        nufmt --config "$DEVENV_ROOT/nufmt.nuon" scripts/
        npm run format
      '';
      description = "Format Rust, TOML, Nix, Nushell, and frontend files";
    };

    proj-lint = {
      exec = ''
        cargo clippy --workspace --all-targets -- -D warnings
        cargo deny check
        tombi lint
        typos
        npm run typecheck
        npm run knip
      '';
      description = "Run all Rust, TOML, spelling, and TypeScript checks";
    };
  };
}

{ ... }:
{
  scripts = {
    # devcontainer and vscode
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
        devcontainer-link-tools "$@"
        vscode-install-extensions "$@"
      '';
      description = "Run all devcontainer and VS Code sync steps";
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

    sync-agent-links = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/agents/sync-claude-links.nu" "$DEVENV_ROOT"
      '';
      description = "Sync relative skill symlinks from .agents/skills to .claude/skills";
    };
  };
}

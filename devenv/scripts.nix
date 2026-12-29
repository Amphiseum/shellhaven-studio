{ pkgs, lib, ... }:
let
  tauri-libs = import ./modules/tauri-libs.nix pkgs;
in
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

    dev-code = {
      exec = ''
        vscode-merge-settings "$DEVENV_ROOT"
        exec env -u DIRENV_DIFF -u DIRENV_WATCHES -u DIRENV_DIR -u LD_LIBRARY_PATH code "$DEVENV_ROOT"
      '';
      description = "Launch VS Code with a clean devenv environment";
    };

    # proj and devenv
    devenv-clean = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devenv/clean.nu" "$@"
      '';
      description = "Remove .devenv and .direnv directories";
    };

    dev-doctor = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devenv/doctor.nu" "$@"
      '';
      description = "Verify env size, git, node_modules, and LSP/formatter health";
    };

    tauri-dev = {
      exec = ''
        export XDG_DATA_DIRS="${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}''${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
        export GIO_MODULE_DIR="${pkgs.glib-networking}/lib/gio/modules"
        export LD_LIBRARY_PATH="${lib.makeLibraryPath tauri-libs}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
        exec cargo tauri dev "$@"
      '';
      description = "Run Tauri dev server with scoped GTK/WebKit runtime libraries";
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

    sync-deps = {
      exec = ''
        fish --no-config "$DEVENV_ROOT/scripts/devenv/sync-deps.fish" "$DEVENV_ROOT"
      '';
      description = "Sync npm dependencies when package.json or package-lock.json changes";
    };
  };
}

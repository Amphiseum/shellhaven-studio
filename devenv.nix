{
  pkgs,
  lib,
  inputs,
  ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;
  tauri-libs = with pkgs; [
    at-spi2-atk
    atkmm
    cairo
    gdk-pixbuf
    glib
    glib-networking
    gtk3
    harfbuzz
    librsvg
    libsoup_3
    openssl
    pango
    webkitgtk_4_1
  ];
in
{
  languages.javascript = {
    enable = true;
    lsp.enable = true;
    nodejs.enable = true;
    npm.enable = true;
  };

  languages.typescript = {
    enable = true;
    lsp.enable = true;
  };

  languages.rust = {
    enable = true;
    lsp.enable = true;
    components = [
      "rustc"
      "cargo"
      "clippy"
      "rustfmt"
      "rust-analyzer"
    ];
  };

  languages.nix = {
    enable = true;
    lsp = {
      enable = true;
      package = pkgs.nil;
    };
  };

  delta.enable = true;

  packages =
    let
      dev-pkgs =
        (with pkgs; [
          cargo-tauri
          cargo-deny

          tombi
          typos

          nixfmt

          jujutsu

          grex
        ])
        ++ (with inputs; [
          aigest.packages.${system}.default
          narancia.packages.${system}.narancia
        ]);
      main-pkgs = with pkgs; [
        gobject-introspection
        pkg-config
      ];
      shell-pkgs =
        let
          main-shell-pkgs = with pkgs; [
            nushell
            fish
            fish-lsp

            ripgrep
            fd
            eza
            pipr
            bottom
            jq
            tokei
            git-graph
            hyperfine
            sd
            dust
            procs
            tldr
          ];
          bat-pkgs =
            (with pkgs; [
              bat
            ])
            ++ (
              with pkgs;
              with bat-extras;
              [
                batdiff
                batgrep
                batman
                batwatch
              ]
            );
        in
        main-shell-pkgs ++ bat-pkgs;
    in
    main-pkgs ++ shell-pkgs ++ tauri-libs ++ dev-pkgs;

  env = {
    OPENSSL_NO_VENDOR = "1";
    XDG_DATA_DIRS = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}";
    GIO_MODULE_DIR = "${pkgs.glib-networking}/lib/gio/modules";
    PKG_CONFIG_PATH = lib.makeSearchPathOutput "dev" "lib/pkgconfig" tauri-libs;
    LD_LIBRARY_PATH = lib.makeLibraryPath tauri-libs;
  };

  scripts = {
    # devenv scripts
    devenv-clean = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/devenv/clean.nu" "$@"
      '';
      description = "Removes .devenv and .direnv dirs";
    };
    devenv-proj-lint = {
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
    devenv-agents-sync-agent-links = {
      exec = ''
        nu "$DEVENV_ROOT/scripts/agents/sync-claude-links.nu" "$DEVENV_ROOT"
      '';
      description = "Sync relative skill symlinks from .agents/skills to .claude/skills";
    };
  };

  git-hooks.hooks = {
    auto-format = {
      enable = true;
      name = "auto-format";
      entry = "nu scripts/git-hooks/auto-format.nu";
      pass_filenames = false;
      stages = [ "pre-commit" ];
    };

    typos = {
      enable = true;
      name = "typos";
      entry = "typos";
      pass_filenames = false;
      stages = [ "pre-commit" ];
    };

    tombi-lint = {
      enable = true;
      name = "tombi-lint";
      entry = "tombi lint";
      types = [ "toml" ];
      stages = [ "pre-commit" ];
    };

    nixfmt = {
      enable = true;
      raw.stage_fixed = true;
    };

    # nufmt = {
    #   enable = true;
    #   settings.configPath = ./nufmt.nuon;
    #   raw.stage_fixed = true;
    # };
  };

  enterShell = ''
    nu "$DEVENV_ROOT/scripts/devcontainer/merge-vscode-settings.nu" "$DEVENV_ROOT"
    nu "$DEVENV_ROOT/scripts/devcontainer/link-devenv-tools.nu" "$DEVENV_ROOT"
    nu "$DEVENV_ROOT/scripts/devcontainer/install-vscode-extensions.nu" "$DEVENV_ROOT"
  '';
}

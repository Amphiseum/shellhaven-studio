{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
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
            pipr
            jq
            tokei
            sd
            dust
            procs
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
    main-pkgs ++ shell-pkgs ++ dev-pkgs;
}

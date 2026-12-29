{ pkgs, inputs, ... }:
let
  # for nightly to get unstable niceties
  unstable-rustfmt = import ./modules/unstable-rustfmt.nix { inherit pkgs inputs; };
in
{
  packages = [ unstable-rustfmt ];

  env.RUSTFMT = "${unstable-rustfmt}/bin/rustfmt";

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
      "rust-analyzer"
    ];
  };

  languages.nix = {
    enable = true;
    lsp.enable = true;
  };
}

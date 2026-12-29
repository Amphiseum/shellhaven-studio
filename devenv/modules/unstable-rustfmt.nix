{ pkgs, inputs }:
let
  rustPkgs = pkgs.extend inputs.rust-overlay.overlays.default;
  nightlyToolchain = rustPkgs.rust-bin.selectLatestNightlyWith (
    toolchain:
    toolchain.minimal.override {
      extensions = [ "rustfmt" ];
    }
  );
  rustfmt = pkgs.writeShellScriptBin "rustfmt" ''
    exec ${nightlyToolchain}/bin/rustfmt "$@"
  '';
  cargoFmt = pkgs.writeShellScriptBin "cargo-fmt" ''
    export RUSTFMT="''${RUSTFMT:-${nightlyToolchain}/bin/rustfmt}"
    exec ${nightlyToolchain}/bin/cargo-fmt "$@"
  '';
in
pkgs.symlinkJoin {
  name = "nightly-rustfmt";
  paths = [
    rustfmt
    cargoFmt
  ];
}

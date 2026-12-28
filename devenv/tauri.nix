{ pkgs, lib, ... }:
let
  tauri-libs = import ./modules/tauri-libs.nix pkgs;
in
{
  packages =
    tauri-libs
    ++ (with pkgs; [
      cargo-tauri
      gobject-introspection
      pkg-config
    ]);

  env = {
    OPENSSL_NO_VENDOR = "1";
    PKG_CONFIG_PATH = lib.makeSearchPathOutput "dev" "lib/pkgconfig" tauri-libs;
  };
}

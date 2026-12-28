{ pkgs, lib, ... }:
let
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
  packages =
    tauri-libs
    ++ (with pkgs; [
      cargo-tauri
      gobject-introspection
      pkg-config
    ]);

  env = {
    OPENSSL_NO_VENDOR = "1";
    XDG_DATA_DIRS = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}";
    GIO_MODULE_DIR = "${pkgs.glib-networking}/lib/gio/modules";
    PKG_CONFIG_PATH = lib.makeSearchPathOutput "dev" "lib/pkgconfig" tauri-libs;
    LD_LIBRARY_PATH = lib.makeLibraryPath tauri-libs;
  };
}

FROM nixos/nix:latest

RUN mkdir -p /etc/nix && cat <<'EOF' >> /etc/nix/nix.conf
experimental-features = nix-command flakes
sandbox = false
accept-flake-config = true
extra-substituters = https://devenv.cachix.org
extra-trusted-public-keys = devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=
EOF

RUN nix profile add --priority 4 \
  nixpkgs#bashInteractive \
  nixpkgs#coreutils \
  nixpkgs#curl \
  nixpkgs#findutils \
  nixpkgs#fish \
  nixpkgs#git \
  nixpkgs#gnugrep \
  nixpkgs#gnused \
  nixpkgs#gnutar \
  nixpkgs#gzip \
  nixpkgs#nushell \
  nixpkgs#openssh \
  nixpkgs#patchelf \
  nixpkgs#starship \
  nixpkgs#which \
  && nix profile add --priority 3 nixpkgs#procps

RUN (nix build --no-link --max-jobs 0 nixpkgs#devenv && nix profile add --priority 4 nixpkgs#devenv) \
  || nix profile add --priority 4 github:cachix/devenv/latest

RUN mkdir -p /usr/local/bin \
  && ln -sf /root/.nix-profile/bin/bash /bin/bash \
  && ln -sf /root/.nix-profile/bin/fish /usr/local/bin/fish \
  && ln -sf /root/.nix-profile/bin/nu /usr/local/bin/nu

RUN set -euo pipefail \
  && mkdir -p /nix/var/nix/gcroots/devcontainer /lib /lib64 /opt/nix-ld/lib \
  && nix build --out-link /nix/var/nix/gcroots/devcontainer/nix-ld nixpkgs#nix-ld \
  && nix build --out-link /nix/var/nix/gcroots/devcontainer/glibc nixpkgs#glibc.out \
  && nix build --out-link /nix/var/nix/gcroots/devcontainer/cc-lib nixpkgs#stdenv.cc.cc.lib \
  && nix build --out-link /nix/var/nix/gcroots/devcontainer/zlib nixpkgs#zlib.out \
  && nix build --out-link /nix/var/nix/gcroots/devcontainer/openssl nixpkgs#openssl.out \
  && ARCH="$(uname -m)" \
  && if [ "$ARCH" = "x86_64" ]; then \
       ln -sf /nix/var/nix/gcroots/devcontainer/nix-ld/libexec/nix-ld /lib64/ld-linux-x86-64.so.2; \
       ln -sf /nix/var/nix/gcroots/devcontainer/glibc/lib/ld-linux-x86-64.so.2 /opt/nix-ld/ld-linux; \
     elif [ "$ARCH" = "aarch64" ]; then \
       ln -sf /nix/var/nix/gcroots/devcontainer/nix-ld/libexec/nix-ld /lib/ld-linux-aarch64.so.1; \
       ln -sf /nix/var/nix/gcroots/devcontainer/glibc/lib/ld-linux-aarch64.so.1 /opt/nix-ld/ld-linux; \
     fi \
  && ln -sf /nix/var/nix/gcroots/devcontainer/cc-lib/lib/*.so* /opt/nix-ld/lib/ \
  && ln -sf /nix/var/nix/gcroots/devcontainer/zlib/lib/*.so* /opt/nix-ld/lib/ \
  && ln -sf /nix/var/nix/gcroots/devcontainer/openssl/lib/*.so* /opt/nix-ld/lib/ \
  && ln -sf /nix/var/nix/gcroots/devcontainer/glibc/lib/*.so* /opt/nix-ld/lib/ \
  && test -e /opt/nix-ld/ld-linux \
  && test -e /opt/nix-ld/lib/libc.so.6 \
  && test -e /opt/nix-ld/lib/libstdc++.so.6 \
  && test -e /opt/nix-ld/lib/libz.so.1 \
  && printf 'NAME="NixOS"\nID=nixos\nPRETTY_NAME="NixOS (devcontainer)"\n' > /etc/os-release

ENV NIX_LD=/opt/nix-ld/ld-linux
ENV NIX_LD_LIBRARY_PATH=/opt/nix-ld/lib
ENV PATH="/usr/local/bin:/root/.nix-profile/bin:/nix/var/nix/profiles/default/bin:${PATH}"

RUN mkdir -p /root/.config/direnv /root/.config/fish \
  && echo 'source /root/.nix-profile/share/nix-direnv/direnvrc' > /root/.config/direnv/direnvrc \
  && echo 'eval "$(direnv hook bash)"' >> /root/.bashrc \
  && echo 'direnv hook fish | source' >> /root/.config/fish/config.fish

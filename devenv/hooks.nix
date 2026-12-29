{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  unstable-rustfmt = import ./modules/unstable-rustfmt.nix { inherit pkgs inputs; };
in
{
  git-hooks.hooks = {
    nixfmt = {
      enable = true;
      raw.stage_fixed = true;
    };

    nufmt = {
      enable = true;
      settings.configPath = ../nufmt.nuon;
      raw.stage_fixed = true;
    };

    rustfmt = {
      enable = true;
      package = lib.mkForce unstable-rustfmt;
      entry = lib.mkForce "${unstable-rustfmt}/bin/rustfmt --edition 2024";
      raw.stage_fixed = true;
    };

    tombi-format = {
      enable = true;
      name = "tombi-format";
      entry = "tombi format";
      types = [ "toml" ];
      raw.stage_fixed = true;
    };

    prettier = {
      enable = true;
      name = "prettier";
      entry = "./node_modules/.bin/prettier --write --ignore-unknown";
      files = "\\.(ts|tsx|js|jsx|mjs|cjs|vue|astro|json|css|scss|html|md|ya?ml)$";
      raw.stage_fixed = true;
    };

    tombi-lint = {
      enable = true;
      name = "tombi-lint";
      entry = "tombi lint";
      types = [ "toml" ];
    };

    typos = {
      enable = true;
      name = "typos";
      entry = "typos";
      pass_filenames = false;
    };

    validate-local-skills = {
      enable = true;
      name = "validate-local-skills";
      entry = "nu --no-config-file scripts/agents/validate-local-skills.nu";
      files = "^\\.agents/skills/.*/SKILL\\.md$";
    };

    narancia = {
      enable = true;
      name = "narancia";
      entry = "sh -c 'narancia -f && git add narancia.txt'";
      pass_filenames = false;
      raw.always_run = true;
    };
  };
}

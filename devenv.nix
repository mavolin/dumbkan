{ pkgs, ... }: {
  git-hooks.hooks = {
    # keep-sorted start block=yes
    action-validator.enable = true;
    actionlint.enable = true;
    keep-sorted.enable = true;
    mixed-line-endings.enable = true;
    nixfmt.enable = true;
    trim-trailing-whitespace.enable = true;
    # keep-sorted end
  };

  languages.javascript = {
    enable = true;
    bun.enable = true;
  };
  profiles.ci.module.languages.javascript = {
    nodejs.enable = false;
    lsp.enable = false;
  };

  packages = with pkgs; [
    goreleaser
    staticx
  ];

  languages.nix.enable = true;
  profiles.ci.module.languages.nix.enable = false;
}

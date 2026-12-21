{
  inputs = {
    # keep-sorted start block=yes
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    # keep-sorted end
  };

  outputs =
    {
      self,
      # keep-sorted start
      git-hooks,
      nixpkgs,
      # keep-sorted end
    }@inputs:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
      pkgsFor =
        system:
        import nixpkgs {
          inherit system;
        };
    in
    {
      formatter = forAllSystems (system: (pkgsFor system).nixfmt-rfc-style);

      checks = forAllSystems (system: {
        pre-commit-check = inputs.git-hooks.lib.${system}.run {
          src = ./.;
          hooks = {
            # keep-sorted start block=yes
            action-validator.enable = true;
            actionlint.enable = true;
            keep-sorted.enable = true;
            mixed-line-endings.enable = true;
            nixfmt.enable = true;
            trim-trailing-whitespace.enable = true;
            # keep-sorted end
          };
        };
      });

      devShells = forAllSystems (system: {
        default =
          let
            pkgs = pkgsFor system;
            inherit (self.checks.${system}.pre-commit-check) shellHook enabledPackages;
          in
          pkgs.mkShell {
            inherit shellHook;
            packages =
              (with pkgs; [
                # keep-sorted start
                bun
                goreleaser
                # keep-sorted end
              ])
              ++ enabledPackages;
          };
      });
    };
}

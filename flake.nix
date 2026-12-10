{
  description = "typst development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-github-actions = {
      url = "github:nix-community/nix-github-actions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pre-commit-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nix-github-actions,
      pre-commit-hooks,
      treefmt-nix,
      self,
    }:
    let
      systems = nixpkgs.lib.platforms.unix;
      eachSystem =
        f:
        nixpkgs.lib.genAttrs systems (
          system:
          f (
            import nixpkgs {
              inherit system;
              config = { };
              overlays = [ ];
            }
          )
        );
      treefmt = eachSystem (
        pkgs:
        treefmt-nix.lib.evalModule pkgs (_: {
          projectRootFile = "flake.nix";
          programs = {
            # typst
            typstyle.enable = true;
            # markdown
            mdformat.enable = true;
            # nix
            nixfmt.enable = true;
            statix.enable = true;
          };
        })
      );
      mkApp = drv: {
        type = "app";
        program = "${drv}${drv.passthru.exePath or "/bin/${drv.pname or drv.name}"}";
      };
    in
    {

      devShells = eachSystem (
        pkgs:
        let
          inherit (self.checks.${pkgs.stdenv.hostPlatform.system}) pre-commit-check;
        in
        {
          default = pkgs.mkShellNoCC {
            buildInputs = pre-commit-check.enabledPackages;
            inherit (pre-commit-check) shellHook;
            packages = with pkgs; [
              typst
              typstyle
              zathura
              gnumake
            ];
          };
        }
      );

      checks = eachSystem (pkgs: {
        pre-commit-check = pre-commit-hooks.lib.${pkgs.stdenv.hostPlatform.system}.run {
          # TODO: filter src
          src = ./.;
          hooks = {
            treefmt = {
              enable = true;
              packageOverrides.treefmt = self.formatter.${pkgs.stdenv.hostPlatform.system};
            };
          };
        };
      });

      formatter = eachSystem (pkgs: treefmt.${pkgs.stdenv.hostPlatform.system}.config.build.wrapper);

      githubActions = nix-github-actions.lib.mkGithubMatrix {
        checks =
          let
            onlySupported = nixpkgs.lib.getAttrs [
              "x86_64-linux"
              "aarch64-darwin"
            ];
          in
          (onlySupported self.checks) // (onlySupported self.packages);
      };
    };
}

{
  description = "Neovim config of sqrtxander";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    wrappers.url = "github:nix-community/nix-wrapper-modules";
  };

  outputs = {nixpkgs, ...} @ inputs: let
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
  in {
    packages = forAllSystems (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        pkgList = with pkgs; [
          # bash
          bash-language-server
          beautysh

          # haskell
          haskell-language-server
          fourmolu
          haskellPackages.cabal-fmt

          # lua
          emmylua-ls
          stylua

          # nix
          nixd
          alejandra

          # python
          ty
          ruff

          # sqlite
          sleek

          # typescript
          typescript-language-server
          eslint_d

          # typst
          tinymist
          typstyle
          websocat

          # other
          prettierd

          # tools
          cargo
          gcc
          gcc
          gnumake
          ripgrep
          tree-sitter
        ];
      in {
        default = inputs.wrappers.wrappers.neovim.wrap {
          inherit pkgs;
          env.CONFIG_ROOT = ./.;
          runtimePkgs = pkgList;
          settings.config_directory = ./.;
        };
      }
    );
  };
}

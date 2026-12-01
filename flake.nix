{
  description = "Neovim config of sqrtxander";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    wrappers.url = "github:nix-community/nix-wrapper-modules";
    snytaqlite.url = "github:LalitMaganti/syntaqlite";
  };

  outputs = {nixpkgs, ...} @ inputs: let
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
  in {
    packages = forAllSystems (
      system: let
        pkgs = nixpkgs.packages.${system};
        pkgList = with pkgs; [
          # bash
          bash-language-server
          beautysh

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
          inputs.syntaqlite.packages.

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

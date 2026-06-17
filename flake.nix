{
  description = "Custom Iosevka font";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.iosevka.override {
          set = "Iris";
          privateBuildPlan = builtins.readFile ./private-build-plans.toml;
        };
        packages.iosevka-iris = self.packages.${system}.default;
      }
    ) // {
      nixConfig = {
        extra-substituters = [
          "https://attic.ixora-0.dev/fonts"
        ];
        extra-trusted-public-keys = [
          "fonts:NSQhVo8Wc9qzPdKiXrufZ9qW+MKv6j1JMfSNES0VY0o="
        ];
      };
    };
}

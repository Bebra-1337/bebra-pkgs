{
  description = "bebra-pkgs — personal package set";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system: {
        bettersoundcloud = nixpkgs.legacyPackages.${system}.callPackage ./pkgs/bettersoundcloud { };
        default = self.packages.${system}.bettersoundcloud;
      });

      overlays.default = final: prev: {
        bettersoundcloud = final.callPackage ./pkgs/bettersoundcloud { };
      };
    };
}

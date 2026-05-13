{
  description = "SteamOS Nix";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs@{
    nixpkgs,
    home-manager,
    ...
  }: let
    username = "deck";
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    secrets = builtins.fromTOML (builtins.readFile ./secrets.toml);
    specialArgs = { inherit username secrets; };
  in {
    homeConfigurations = {
      "${username}" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = inputs // specialArgs;
        modules = [
          ./home
        ];
      };
    };
  };
}

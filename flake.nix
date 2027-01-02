{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      user = "mista";
      system = "x86_64-linux";
      state = "26.11";
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "${system}";
        specialArgs = { inherit inputs user state; };
        modules = [
          ./system/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.${user} = import ./home/home.nix;
              extraSpecialArgs = { inherit inputs user state; };
              backupFileExtension = "backup";
            };
          }
        ];
      };
    };
}

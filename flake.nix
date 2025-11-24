{
  description = "My NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager }@inputs: {
    nixosConfigurations = {
      "nixos" = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        
        # モジュール（設定ファイル）のインポート
        modules = [
          ./configuration.nix 
          home-manager.nixosModules.home-manager
          ./hardware-configuration.nix
        ];
      };
    };
  };
}

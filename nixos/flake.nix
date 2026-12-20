{
  description = "rozytka flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    zapret.url = "git+https://github.com/kartavkun/zapret-discord-youtube.git";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    tg-ws-proxy.url = "git+https://github.com/pialtor/tg-ws-proxy-flake.git";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
   # lazyvim.url = "github:pfassina/lazyvim-nix";  
    elyprism = {
      url = "git+https://github.com/ElyPrismLauncher/Launcher.git";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-stable, home-manager, elyprism, zapret, tg-ws-proxy, ... }@inputs: 
    let
      system = "x86_64-linux";
    
    pkgs-stable = import nixpkgs-stable {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs pkgs-stable tg-ws-proxy; };

      modules = [
        ./configuration.nix
	zapret.nixosModules.withTestTools
	home-manager.nixosModules.home-manager
	{ nixpkgs.hostPlatform = system; }

        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
            
          home-manager.users.rozytka = {
            imports = [ 
	            ./home-manager/home.nix
#	            lazyvim.homeManagerModules.default
	          ];
          };
	      }
      ];
    };
  };
}

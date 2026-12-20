{
  description = "Punisher's NixOS config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    any-nix-shell = {
      url = "github:samjoshuadud/any-nix-shell";
      flake = false;
    };
    nixs.url = "github:samjoshuadud/nixs";
    waylandar = {
      url = "github:samjoshuadud/waylandar";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    barpyr = {
      url = "git+file:///home/punisher/Projects/barpyr";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, zen-browser, any-nix-shell, nixs, waylandar, barpyr, lanzaboote, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        lanzaboote.nixosModules.lanzaboote
        {
        nixpkgs.config.allowUnfree = true;
        }
        ./nixos/configuration.nix
        home-manager.nixosModules.home-manager  # ← fix here
        {
          home-manager.useGlobalPkgs = true;
          home-manager.backupFileExtension = "backup";
          home-manager.extraSpecialArgs = { 
            zenBrowser = zen-browser; 
            anyNixShell = any-nix-shell;
            nixs-search = nixs;
            Waylandar = waylandar;
            Barpyr = barpyr;
          };
          home-manager.users.punisher = import ./home-manager/home.nix;
        }
      ];
    };
    };
}

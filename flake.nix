{
  description = "Personal NixOS configuration flake build for daily use.";

  inputs = {

    ## NixPkgs
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-unstable";
    };

    ## Home Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nvf,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      # For Home Manager
      extraSpecialArgs = {
        inherit system;
        inherit inputs;
      };

  # For NixOS
  specialArgs = {
    inherit system;
    inherit inputs;
  };

  swigWrapped = nixpkgs.legacyPackages.${system}.writeShellScriptBin "swig" ''
    ${nixpkgs.legacyPackages.${system}.swig}/bin/swig "$@"
    out=""
    i=0
    for arg in "$@"; do
      if [ "$prev" = "-o" ]; then out="$arg"; fi
      prev="$arg"
    done
    if [ -n "$out" ] && [ -f "$out" ]; then
      ${nixpkgs.legacyPackages.${system}.gnused}/bin/sed -i 's/PyInt_FromLong/PyLong_FromLong/g' "$out"
    fi
  '';

  pkgs = import nixpkgs {
    inherit system;
    config.allowUnfree = true;
    overlays = [
      (final: prev: {
        pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
          (python-final: python-prev: {
            pykcs11 = python-prev.pykcs11.overridePythonAttrs (old: {
              nativeBuildInputs = [ swigWrapped ];
              postPatch = old.postPatch or "";
            });
          })
        ];
      })
    ];
  };

in
{

  nixosConfigurations.default = nixpkgs.lib.nixosSystem {
    inherit specialArgs;
    modules = [
      ./configuration.nix
    ];
  };

  homeConfigurations."officialrajdeepsingh@nixos" = home-manager.lib.homeManagerConfiguration {
    pkgs = pkgs;
    modules = [
          nvf.homeModules.default # <- this imports the home-manager module that provides the options
          ./home.nix
        ];
        inherit extraSpecialArgs; # Ensure inputs is passed
      };
    };
}

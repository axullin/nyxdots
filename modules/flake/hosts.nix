{
  config,
  lib,
  inputs,
  ...
}:
let
  hosts = import ../../lib/hosts.nix;
in
{
  flake.nixosConfigurations = lib.mapAttrs (
    hostName: host:
    let
      nixpkgs = if host.stable then inputs.nixpkgs-stable else inputs.nixpkgs;
      homeManager = if host.stable then inputs.home-manager-stable else inputs.home-manager;
    in
    nixpkgs.lib.nixosSystem {
      inherit (host) system;
      specialArgs = {
        inherit inputs hostName homeManager;
        flakeModules = config.flake.modules;
        inherit (host) userName userEmail;
      };
      modules = [
        { nixpkgs.hostPlatform = host.system; }
        host.module
      ];
    }
  ) hosts;
}

{
  config,
  inputs,
  lib,
  ...
}:
let
  hosts = import ../../lib/hosts.nix;
in
{
  perSystem =
    { pkgs, system, ... }:
    let
      hostPackages = lib.mapAttrs (
        hostName: _: config.flake.nixosConfigurations.${hostName}.config.system.build.toplevel
      ) (lib.filterAttrs (_: host: host.system == system) hosts);
    in
    {
      packages = import ../../pkgs { inherit pkgs inputs; } // hostPackages;
    };
}

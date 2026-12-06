{ pkgs, ... }:
{
  longshot-launcher = pkgs.callPackage ./longshot-launcher.nix { };
}

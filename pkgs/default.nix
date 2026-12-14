{ pkgs, ... }:
{
  longshot-launcher = pkgs.callPackage ./longshot-launcher.nix { };
  zotify = pkgs.callPackage ./zotify.nix { };
}

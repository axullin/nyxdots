{
  flake.modules.homeManager.notes =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [ ".config/obsidian" ];
      home.packages = [ pkgs.obsidian ];
    };
}

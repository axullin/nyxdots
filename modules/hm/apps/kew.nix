{
  flake.modules.homeManager.kew =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [ ".config/kew" ];
      home.packages = [ pkgs.kew ];
    };
}

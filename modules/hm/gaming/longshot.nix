{
  flake.modules.homeManager.longshot =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.longshot-launcher ];

      nyx.impermanence.directories = [
        ".local/share/longshot"
        ".cache/longshot"
      ];
    };
}

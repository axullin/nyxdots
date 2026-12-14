{
  flake.modules.homeManager.spotdl =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [ ".config/spotdl" ];

      home.packages = with pkgs; [
        ffmpeg
        spotdl
      ];
    };
}

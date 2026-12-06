{
  flake.modules.homeManager.media =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [
        ".cache/spotify"
        ".config/spotify"
      ];

      home.packages = with pkgs; [
        celluloid
        ffmpeg
        droidcam
        spotify
        vlc
      ];
    };
}

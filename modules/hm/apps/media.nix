{
  flake.modules.homeManager.media =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [
        ".local/share/okular"
        ".local/share/kxmlgui6/okular"
      ];

      nyx.impermanence.files = [ ".config/okularrc" ];

      home.packages = with pkgs; [
        celluloid
        ffmpeg
        droidcam
        papers
        vlc
      ];
    };
}

{
  flake.modules.nixos.thunar =
    { pkgs, ... }:
    {
      nyx.impermanence.home.directories = [
        ".config/Thunar"
        ".config/doublecmd"
        ".config/xarchiver"
        ".local/share/Thunar"
      ];

      programs.thunar = {
        enable = true;
        plugins = with pkgs; [
          thunar-volman
          thunar-archive-plugin
          thunar-vcs-plugin
          thunar-media-tags-plugin
        ];
      };

      environment.systemPackages = with pkgs; [
        doublecmd
        ffmpeg-headless
        ffmpegthumbnailer
        gdk-pixbuf
        xarchiver
      ];

      services.gvfs.enable = true;
      services.tumbler.enable = true;
    };
}

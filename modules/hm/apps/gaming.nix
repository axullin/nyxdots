{
  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    let
      # WaterMedia looks for libvlc on LD_LIBRARY_PATH, then loads codecs from VLC_PLUGIN_PATH.
      prismlauncherPatched =
        (pkgs.prismlauncher.override { additionalLibs = [ pkgs.vlc ]; }).overrideAttrs
          (prev: {
            qtWrapperArgs = prev.qtWrapperArgs ++ [
              "--prefix VLC_PLUGIN_PATH : ${pkgs.vlc}/lib/vlc/plugins"
            ];
          });
    in
    {
      nyx.impermanence.directories = [
        ".local/share/Celeste"
        ".config/Olympus"
        ".local/share/PrismLauncher"
        ".config/libresplit"
      ];

      home.packages = with pkgs; [
        prismlauncherPatched
        (olympus.override {
          celesteWrapper = "steam-run";
        })
      ];
    };
}

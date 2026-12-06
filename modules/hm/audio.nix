{
  flake.modules.homeManager.audio-hm =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        audacity
        pavucontrol
        playerctl
        reaper
      ];

      nyx.impermanence.directories = [
        ".config/audacity"
        ".config/REAPER"
        ".local/share/REAPER"
      ];
    };
}

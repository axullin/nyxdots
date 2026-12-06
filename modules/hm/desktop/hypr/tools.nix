{
  flake.modules.homeManager.tools =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      cfg = config.nyx.desktop.hyprland;
    in
    {
      config = lib.mkIf cfg.enable {
        nyx.impermanence.directories = [
          ".cache/awww"
          ".config/clipse"
        ];

        home.packages = with pkgs; [
          hyprpicker
          hyprshot
          wl-clipboard
          clipse
          awww
          brightnessctl
        ];
      };
    };
}

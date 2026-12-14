{
  flakeModules,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = with flakeModules.homeManager; [
    discord-desktop-hm
    fastfetch
    firefox-hm
    fish
    git
    home-manager-hm
    impermanence-hm
    kitty
    nixvim
    notes
    noctalia-hm
    spicetify
    starship
    theme
    tmux
    tools
    hyprland-hm
  ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    libreoffice
    playerctl
    ungoogled-chromium
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = [ "firefox.desktop" ];
      "x-scheme-handler/http" = [ "firefox.desktop" ];
      "x-scheme-handler/https" = [ "firefox.desktop" ];
    };
  };

  programs.noctalia.settings.wallpaper = lib.mkForce {
    directory = "${inputs.assets}/wallpapers";
    transition = [ "wipe" ];
    transition_on_startup = false;
    default.path = "${inputs.assets}/wallpapers/waterfall.png";
    monitors = { };
  };

  wayland.windowManager.hyprland.settings.monitor = lib.mkForce {
    output = "eDP-1";
    mode = "preferred";
    position = "auto";
    scale = 1;
  };

  nyx.terminal = {
    fastfetch.enable = true;
    starship.enable = true;
  };
}

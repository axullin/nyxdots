{ flakeModules, ... }:
{
  imports = with flakeModules.homeManager; [
    onepassword-hm
    browsers
    firefox-hm
    firefox-look-hm
    zen
    chat
    cli
    creative
    darkproject-hm
    dev
    gaming
    kew
    media
    notes
    notion
    terminal
    discord-hm
    audio-hm
    home-manager-hm
    impermanence-hm
    anki
    cava
    hypridle
    hyprlock
    tools
    hyprland-hm
    kitty
    noctalia-hm
    rofi
    spotify-player
    spicetify
    spotdl
    theme
    longshot
    blender
    bambu-hm
    fastfetch
    fish
    git
    nixvim
    starship
    tmux
  ];

  home.stateVersion = "26.05";

  nyx = {
    terminal = {
      starship.enable = true;
      fastfetch.enable = true;
    };

    apps = {
      darkproject.enable = true;
      discord.enable = true;
      zen.enable = true;
    };

    modeling.enable = true;
  };
}

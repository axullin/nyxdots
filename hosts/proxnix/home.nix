{ hmModules, ... }:
{
  imports = with hmModules; [
    home-manager-hm
    impermanence-hm
    fastfetch
    fish
    git
    nixvim
    starship
    tmux
  ];

  home.stateVersion = "26.05";

  nyx.terminal = {
    fastfetch.enable = true;
    starship.enable = true;
  };
}

{
  flake.modules.homeManager.terminal =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [ ".config/kotofetch" ];

      home.packages = with pkgs; [
        catnip
        kotofetch
        terminal-rain-lightning
        tty-clock
      ];
    };
}

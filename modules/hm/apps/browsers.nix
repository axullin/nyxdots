{
  flake.modules.homeManager.browsers =
    { pkgs, ... }:
    {
      # Tor Browser intentionally has no persistence entry; its profile is private, ephemeral state.
      nyx.impermanence.directories = [ ".config/BraveSoftware" ];

      home.packages = with pkgs; [
        brave
        tor-browser
      ];
    };
}

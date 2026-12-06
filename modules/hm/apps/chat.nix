{
  flake.modules.homeManager.chat =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [ ".config/whatsapp-electron" ];

      home.packages = with pkgs; [
        whatsapp-electron
      ];
    };
}

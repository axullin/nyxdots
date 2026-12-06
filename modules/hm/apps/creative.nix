{
  flake.modules.homeManager.creative =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [
        ".config/kdenlive"
        ".local/share/kdenlive"
        ".local/share/krita"
      ];

      nyx.impermanence.files = [
        ".config/kdenliverc"
        ".config/kritarc"
        ".config/kritadisplayrc"
      ];

      home.packages = with pkgs; [
        aseprite
        kdePackages.kdenlive
        krita
      ];
    };
}

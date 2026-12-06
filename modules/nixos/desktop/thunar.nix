{
  flake.modules.nixos.thunar =
    { pkgs, ... }:
    {
      nyx.impermanence.home.directories = [
        ".config/Thunar"
        ".local/share/Thunar"
      ];

      programs.thunar = {
        enable = true;
        plugins = with pkgs; [
          thunar-volman
          thunar-archive-plugin
        ];
      };

      services.gvfs.enable = true;
      services.tumbler.enable = true;
    };
}

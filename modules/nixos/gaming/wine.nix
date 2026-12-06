{
  flake.modules.nixos.wine =
    {
      lib,
      pkgs,
      ...
    }:
    {
      hardware.graphics = {
        enable = lib.mkDefault true;
        enable32Bit = lib.mkDefault true;
      };

      nyx.impermanence.home.directories = [
        ".wine"
        ".local/share/wineprefixes"
      ];

      environment.systemPackages = [
        pkgs.wineWow64Packages.stable
        pkgs.winetricks
        pkgs.protontricks
      ];
    };
}

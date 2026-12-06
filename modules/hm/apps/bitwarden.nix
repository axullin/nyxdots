{
  flake.modules.homeManager.bitwarden =
    {
      config,
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.nyx.apps.bitwarden;
      addons = (pkgs.extend inputs.firefox-addons.overlays.default).firefox-addons;
    in
    {
      options.nyx.apps.bitwarden.serverUrl = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "https://vault.example.net";
        description = "Self-hosted server for the Firefox extension; null uses Bitwarden's hosted service.";
      };

      config = {
        nyx.impermanence.directories = [ ".config/Bitwarden" ];
        home.packages = [ pkgs.bitwarden-desktop ];

        programs.firefox.policies = lib.mkIf (cfg.serverUrl != null) {
          "3rdparty".Extensions.${addons.bitwarden.addonId}.environment.base = cfg.serverUrl;
        };
      };
    };
}

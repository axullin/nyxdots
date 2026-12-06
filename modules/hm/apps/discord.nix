{
  flake.modules.homeManager.discord-hm =
    {
      config,
      inputs,
      lib,
      ...
    }:
    let
      cfg = config.nyx.apps.discord;
    in
    {
      imports = [ inputs.nixcord.homeModules.nixcord ];

      options.nyx.apps.discord.enable = lib.mkEnableOption "Discord with Vencord";

      config = lib.mkIf cfg.enable {
        nyx.impermanence.directories = [
          ".config/discord"
          ".config/Vencord"
        ];

        programs.nixcord = {
          enable = true;
          discord.vencord.enable = true;
          config = {
            frameless = true;
            plugins = {
              hideMedia.enable = true;
              ignoreActivities = {
                enable = true;
                ignorePlaying = true;
                ignoreWatching = true;
              };
            };
          };
        };
      };
    };
}

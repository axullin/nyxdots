{
  flake.modules.homeManager.anki =
    {
      config,
      pkgs,
      ...
    }:
    {
      nyx.impermanence.directories = [
        ".config/anki"
        ".local/share/Anki2"
      ];

      programs.anki = {
        enable = true;
        theme = "dark";
        uiScale = 1.5;
        package = pkgs.anki;
        profiles."axullin".sync = {
          usernameFile = config.home.homeDirectory + "/.config/anki/ankiweb-username";
          keyFile = config.home.homeDirectory + "/.config/anki/ankiweb-sync-key";
        };
        addons = with pkgs; [
          ankiAddons.anki-connect
          ankiAddons.advanced-browser
          ankiAddons.passfail2
          ankiAddons.review-heatmap
        ];
      };
    };
}

{
  flake.modules.homeManager.zen =
    {
      config,
      inputs,
      lib,
      ...
    }:
    let
      cfg = config.nyx.apps.zen;
    in
    {
      imports = [ inputs.zen-browser.homeModules.beta ];

      options.nyx.apps.zen.enable = lib.mkEnableOption "Zen Browser";

      config = lib.mkIf cfg.enable {
        nyx.impermanence.directories = [ ".config/zen" ];

        programs.zen-browser = {
          enable = true;
          setAsDefaultBrowser = false;
        };
      };
    };
}

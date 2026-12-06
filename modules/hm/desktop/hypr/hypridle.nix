{
  flake.modules.homeManager.hypridle =
    { lib, config, ... }:
    let
      cfg = config.nyx.desktop.hyprland;

      lockCmd =
        if config.nyx.desktop.noctalia.enable then
          "noctalia msg session lock"
        else
          "pidof hyprlock || hyprlock";
    in
    {
      config = lib.mkIf cfg.enable {
        services.hypridle = {
          enable = true;
          settings = {
            general = {
              lock_cmd = lockCmd;
              before_sleep_cmd = "loginctl lock-session";
              after_sleep_cmd = "hyprctl dispatch dpms on";
            };

            listener = [
              {
                timeout = 300;
                on-timeout = "loginctl lock-session";
              }
              {
                timeout = 330;
                on-timeout = "hyprctl dispatch dpms off";
                on-resume = "hyprctl dispatch dpms on";
              }
            ];
          };
        };
      };
    };
}

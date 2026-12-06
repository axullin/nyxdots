{
  flake.modules.homeManager.darkproject-hm =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.nyx.apps.darkproject;
      url = "https://software.darkproject.eu/";

      manifest = pkgs.writeText "manifest.json" (
        builtins.toJSON {
          manifest_version = 3;
          name = "Dark Project Lab platform fix";
          version = "1";
          content_scripts = [
            {
              matches = [ "${url}*" ];
              js = [ "fix.js" ];
              run_at = "document_start";
              world = "MAIN";
            }
          ];
        }
      );

      fixScript = pkgs.writeText "fix.js" ''
        if ("NavigatorUAData" in window) {
          Object.defineProperty(NavigatorUAData.prototype, "platform", {
            get: () => "Windows",
          });
        }
      '';

      platformFix = pkgs.runCommand "darkproject-lab-fix" { } ''
        mkdir -p $out
        cp ${manifest} $out/manifest.json
        cp ${fixScript} $out/fix.js
      '';
    in
    {
      options.nyx.apps.darkproject.enable =
        lib.mkEnableOption "a Chromium app window for the Dark Project keyboard web lab";

      config = lib.mkIf cfg.enable {
        nyx.impermanence.directories = [ ".local/share/darkproject-lab" ];

        xdg.desktopEntries.darkproject-lab = {
          name = "Dark Project Lab";
          comment = "Keyboard configurator";
          icon = "input-keyboard";
          categories = [ "Utility" ];
          exec = lib.concatStringsSep " " [
            (lib.getExe pkgs.ungoogled-chromium)
            "--user-data-dir=${config.xdg.dataHome}/darkproject-lab"
            "--load-extension=${platformFix}"
            "--ozone-platform-hint=auto"
            "--no-first-run"
            "--app=${url}"
          ];
        };
      };
    };
}

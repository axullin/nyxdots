{
  flake.modules.nixos.osu =
    { pkgs, ... }:
    let
      osuLazerFileHandler = pkgs.writeTextFile {
        name = "osu-lazer-file-handler";
        destination = "/share/applications/osu-lazer-file-handler.desktop";
        text = ''
          [Desktop Entry]
          Type=Application
          Name=osu! Lazer file handler
          NoDisplay=true
          Exec=osu! %f
          Icon=osu
          Terminal=false
          MimeType=application/x-osu-skin-archive;application/x-osu-replay;
        '';
      };

      osuLazerMimeTypes = pkgs.writeTextFile {
        name = "osu-lazer-mime-types";
        destination = "/share/mime/packages/osu-lazer.xml";
        text = ''
          <?xml version="1.0" encoding="UTF-8"?>
          <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
            <mime-type type="application/x-osu-skin-archive">
              <comment>osu! skin archive</comment>
              <glob pattern="*.osk"/>
            </mime-type>
            <mime-type type="application/x-osu-replay">
              <comment>osu! replay</comment>
              <glob pattern="*.osr"/>
            </mime-type>
          </mime-info>
        '';
      };
    in
    {
      nyx.impermanence.home.directories = [
        ".local/share/osu"
        ".config/OpenTabletDriver"
        ".config/wootility"
      ];

      hardware.wooting.enable = true;

      hardware.opentabletdriver.enable = true;
      hardware.uinput.enable = true;

      environment.systemPackages =
        with pkgs;
        [
          osu-lazer-bin
        ]
        ++ [
          osuLazerFileHandler
          osuLazerMimeTypes
        ];

      xdg.mime.defaultApplications = {
        "application/x-osu-skin-archive" = "osu-lazer-file-handler.desktop";
        "application/x-osu-replay" = "osu-lazer-file-handler.desktop";
      };
    };
}

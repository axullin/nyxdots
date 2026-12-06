{
  flake.modules.nixos.qbittorrent =
    {
      config,
      lib,
      userName,
      ...
    }:
    let
      cfg = config.nyx.media.qbittorrent;
      qbt = config.services.qbittorrent;
    in
    {
      options.nyx.media.qbittorrent = {
        enable = lib.mkEnableOption "headless qBittorrent with a loopback-only web interface";

        downloadDir = lib.mkOption {
          type = lib.types.str;
          default = "/srv/torrents";
          description = "Where completed torrents are saved; owned by the qBittorrent group.";
        };

        webuiPort = lib.mkOption {
          type = lib.types.port;
          default = 8080;
          description = "Web interface port, bound to loopback and accessed through an SSH tunnel.";
        };

        torrentingPort = lib.mkOption {
          type = lib.types.port;
          default = 51413;
          description = "Incoming peer port opened for TCP and UDP.";
        };
      };

      config = lib.mkIf cfg.enable {
        services.qbittorrent = {
          enable = true;
          openFirewall = false;
          inherit (cfg) webuiPort torrentingPort;

          serverConfig = {
            LegalNotice.Accepted = true;
            BitTorrent.Session.DefaultSavePath = cfg.downloadDir;
            Preferences.WebUI = {
              Address = "127.0.0.1";
              LocalHostAuth = false;
            };
          };
        };

        systemd.tmpfiles.settings.qbittorrent.${cfg.downloadDir}.d = {
          mode = "2775";
          inherit (qbt) user group;
        };

        systemd.services.qbittorrent = {
          unitConfig.RequiresMountsFor = [ cfg.downloadDir ];
          serviceConfig.UMask = "0002";
        };

        users.users.${userName}.extraGroups = [ qbt.group ];

        networking.firewall = {
          allowedTCPPorts = [ cfg.torrentingPort ];
          allowedUDPPorts = [ cfg.torrentingPort ];
        };
      };
    };
}

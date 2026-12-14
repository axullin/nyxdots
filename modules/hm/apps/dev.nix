{
  flake.modules.homeManager.dev =
    { pkgs, ... }:
    let
      godot_4_8_rc3 = pkgs.godot.overrideAttrs (oldAttrs: {
        version = "4.8-rc3";
        src = pkgs.fetchFromGitHub {
          owner = "godotengine";
          repo = "godot";
          rev = "3977c58c202fc13f62a41b0899656714d87844d7";
          hash = "sha256-JZ5/ye6KUfWetG/kimAL0d2TsxXBtogApkng2xtm330=";
        };
        env = (oldAttrs.env or { }) // {
          GODOT_VERSION_STATUS = "rc3";
        };
      });
    in
    {
      nyx.impermanence.directories = [
        ".arduino15"
        ".config/arduino-ide"
        ".cursor"
        ".codex"
        ".claude"
        ".local/share/godot"
        ".config/godot"
      ];

      nyx.impermanence.files = [ ".claude.json" ];

      programs.codex = {
        enable = true;
        mutableSettings = true;
        settings.mcp_servers.nixos = {
          command = "${pkgs.mcp-nixos}/bin/mcp-nixos";
          args = [ ];
        };
      };

      home.packages =
        with pkgs;
        [
          cursor-cli
          claude-code
          arduino-cli
          arduino-ide
        ]
        ++ [ godot_4_8_rc3 ];

      # TODO: Switch back to pkgs.godot after Godot 4.8 stable is packaged in nixpkgs.
    };
}

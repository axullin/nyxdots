{
  flake.modules.homeManager.dev =
    { pkgs, ... }:
    {
      nyx.impermanence.directories = [
        ".arduino15"
        ".config/arduino-ide"
        ".cursor"
        ".codex"
        ".local/share/godot"
        ".config/godot"
      ];

      programs.codex = {
        enable = true;
        mutableSettings = true;
        settings.mcp_servers.nixos = {
          command = "${pkgs.mcp-nixos}/bin/mcp-nixos";
          args = [ ];
        };
      };

      home.packages = with pkgs; [
        cursor-cli
        arduino-cli
        arduino-ide
        godot
      ];
    };
}

{
  flake.modules.homeManager.onepassword-hm =
    {
      inputs,
      pkgs,
      ...
    }:
    let
      addons = (pkgs.extend inputs.firefox-addons.overlays.default).firefox-addons;
    in
    {
      nyx.impermanence.directories = [ ".config/1Password" ];

      xdg.configFile."autostart/com.onepassword.OnePassword.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=1Password
        Exec=1password --silent %U
        Terminal=false
        X-GNOME-Autostart-enabled=true
      '';

      programs.firefox = {
        profiles.default.extensions.packages = [ addons.onepassword-password-manager ];
        nativeMessagingHosts = [ pkgs._1password-gui ];
      };
    };
}

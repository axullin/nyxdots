{
  flake.modules.nixos.darkproject-nixos =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.nyx.hardware.darkproject;
    in
    {
      options.nyx.hardware.darkproject.enable =
        lib.mkEnableOption "udev access for Dark Project keyboards";

      config = lib.mkIf cfg.enable {
        services.udev.packages = [
          (pkgs.writeTextDir "lib/udev/rules.d/70-darkproject.rules" ''
            SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", TAG+="uaccess"
            SUBSYSTEM=="usb", ATTRS{idVendor}=="342d", TAG+="uaccess"
          '')
        ];
      };
    };
}

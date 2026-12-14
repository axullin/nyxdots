{
  flakeModules,
  hostName,
  userName,
  lib,
  ...
}:
{
  imports = with flakeModules.nixos; [
    audio-nixos
    fonts
    home-manager-nixos
    hyprland-nixos
    impermanence-nixos
    kernel
    loader
    ly
    nh
    nix
    nixpkgs
    noctalia-nixos
    secure-boot
    substituters
    thunar
    user
    wayland
    zram
  ];

  home-manager.users.${userName}.imports = [ ./home.nix ];

  nyx = {
    desktop = {
      hyprland.enable = true;
      noctalia.enable = true;
    };

    hardware.zram.enable = true;

    # Start with systemd-boot; enable Lanzaboote after the first successful boot.
    boot.secure-boot.enable = false;
  };

  boot.loader.timeout = 5;
  boot.lanzaboote.configurationLimit = lib.mkForce 3;
  zramSwap.memoryPercent = 25;

  services.displayManager.ly.settings.allow_empty_password = lib.mkForce false;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  networking = {
    inherit hostName;
    networkmanager.enable = true;
  };

  nix.settings = {
    max-jobs = 2;
    cores = 2;
    keep-outputs = false;
    keep-derivations = false;
  };

  powerManagement.enable = true;
  services.libinput.enable = true;
  services.power-profiles-daemon.enable = true;

  system.stateVersion = "26.11";
}

{
  flakeModules,
  hostName,
  userName,
  ...
}:
{
  imports = with flakeModules.nixos; [
    kernel
    loader
    secure-boot
    home-manager-nixos
    impermanence-nixos
    sops-nixos
    nh
    nix
    nixpkgs
    substituters
    user
    automodpack
    backrooms
    nivel
    server
    playit
    ssh
  ];

  home-manager.users.${userName}.imports = [ ./home.nix ];

  nyx = {
    boot = {
      cachyosKernel.enable = false;
      secure-boot.enable = false;
      grub.enable = true;
    };

    minecraft = {
      enable = true;
      dataDir = "/srv/minecraft";
      jvmOpts = "-Xmx4G -Xms4G";
      nivel.enable = true;
    };

    networking = {
      playit.enable = true;
      ssh.authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJSv9RClAbJ9RXzA9UDixha7YoHqV1V32pYbix2Racfn axul.full@gmail.com" # Nivis
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAReT7ZbDkP6UVMJLVQSGQuW2srDotgy8fX/kmbtUgMX termux" # Termux
      ];
    };
  };

  networking = {
    inherit hostName;
    networkmanager.enable = true;
  };

  system.stateVersion = "26.05";
}

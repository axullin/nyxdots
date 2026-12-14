{
  flakeModules,
  hostName,
  userName,
  ...
}:
{
  imports = with flakeModules.nixos; [
    audio-nixos
    kernel
    loader
    secure-boot
    home-manager-nixos
    impermanence-nixos
    sops-nixos
    nh
    nix
    nix-ld
    nixpkgs
    substituters
    user
    onepassword-nixos
    davinci-resolve
    flatpak
    fonts
    hyprland-nixos
    ly
    noctalia-nixos
    obs-studio
    thunar
    wayland
    aagl
    osu
    steam
    wine
    amdgpu
    darkproject-nixos
    zram
    automodpack
    backrooms
    nivel
    server
    qbittorrent
    ssh
    bambu-nixos
    qemu
    docker
  ];

  home-manager.users.${userName}.imports = [ ./home.nix ];

  nyx = {
    desktop = {
      hyprland.enable = true;
      noctalia.enable = true;
      davinci-resolve = {
        enable = true;
        studio = true;
        aacFix = true;
        extraCommands = "";
      };
    };

    hardware = {
      amdgpu.enable = true;
      zram.enable = true;
    };

    printing3d.enable = true;

    hardware.darkproject.enable = true;

    media.qbittorrent = {
      enable = true;
      downloadDir = "/mnt/storage/torrents";
    };

    gaming.aagl = {
      enable = true;
      "anime-game-launcher".enable = true;
    };

    boot = {
      cachyosKernel.enable = true;
      secure-boot.enable = true;
      silent-boot.enable = true;
    };

    impermanence.enable = true;

    minecraft = {
      enable = false;
      dataDir = "/mnt/storage/minecraft";
      jvmOpts = "-Xmx8G -Xms8G";
      nivel.enable = false;
    };

    networking.ssh.authorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKRAbpkt1DB/15wP2/tqEJNzrZygiQHANiOXxtquLUAn axul.full@gmail.com" # Proxnix
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJSv9RClAbJ9RXzA9UDixha7YoHqV1V32pYbix2Racfn axul.full@gmail.com" # Nivis
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAReT7ZbDkP6UVMJLVQSGQuW2srDotgy8fX/kmbtUgMX termux" # Termux
    ];
  };

  networking = {
    inherit hostName;
    networkmanager.enable = true;
  };

  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/26dd8624-a605-7944-9671-99dcd58f79fc";
    fsType = "btrfs";
    options = [
      "noatime"
      "compress=zstd"
      "nofail"
    ];
  };

  system.stateVersion = "25.11";
}

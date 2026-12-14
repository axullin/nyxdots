{
  description = "My personal NixOS flake configuration  ";

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/release-26.05";

    # Last nixos-unstable with ROCm 7.1.1. needed for resolve
    nixpkgs-rocm711.url = "github:nixos/nixpkgs/c6290c3c1962ea78e67ca5538e6c1b8c0e9d4a76";
    nixpkgs-rocm711.flake = false;

    nixpkgs-resolve2104.url = "github:nixos/nixpkgs/858bbc25e2425a018ab9969bc939b701ce886e89";
    nixpkgs-resolve2104.flake = false;

    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    home-manager-stable.url = "github:nix-community/home-manager/release-26.05";
    home-manager-stable.inputs.nixpkgs.follows = "nixpkgs-stable";

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";

    disko.url = "github:nix-community/disko/latest";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    lanzaboote.url = "github:nix-community/lanzaboote";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";

    nixcord.url = "github:kaylorben/nixcord";
    nixcord.inputs.nixpkgs.follows = "nixpkgs";

    zen-browser.url = "github:0xc000022070/zen-browser-flake/beta";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser.inputs.home-manager.follows = "home-manager";

    firefox-addons.url = "git+https://gitlab.com/rycee/nur-expressions.git?dir=pkgs/firefox-addons";
    firefox-addons.inputs.nixpkgs.follows = "nixpkgs";

    playit.url = "github:pedorich-n/playit-nixos-module";
    playit.inputs.nixpkgs.follows = "nixpkgs";
    playit.inputs.flake-parts.follows = "flake-parts";

    aagl.url = "github:ezKEa/aagl-gtk-on-nix";
    aagl.inputs.nixpkgs.follows = "nixpkgs";

    assets.url = "github:axullin/assets";
    assets.flake = false;

    modpacks.url = "github:axullin/modpacks";
    modpacks.inputs.nixpkgs.follows = "nixpkgs";
    modpacks.inputs.nix-minecraft.follows = "nix-minecraft";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    import-tree.url = "github:vic/import-tree";
    treefmt-nix.url = "github:numtide/treefmt-nix";
    impermanence.url = "github:nix-community/impermanence";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";
    noctalia.url = "github:noctalia-dev/noctalia/";
    nixvim.url = "github:nix-community/nixvim";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };
}

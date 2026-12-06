{
  flake.modules.nixos.flatpak =
    { inputs, ... }:
    {
      imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

      nyx.impermanence.home.directories = [ ".var/app/org.vinegarhq.Sober" ];

      services.flatpak = {
        enable = true;
        packages = [
          "org.vinegarhq.Sober"
        ];
      };
    };
}

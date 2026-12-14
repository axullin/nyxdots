{
  flake.modules.nixos.sops-nixos =
    {
      config,
      hostName,
      inputs,
      ...
    }:
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops.defaultSopsFile = ../../../secrets/${hostName}.yaml;
      sops.age.keyFile = "${config.nyx.impermanence.prefix}/var/lib/sops-nix/${hostName}/keys.txt";
    };
}

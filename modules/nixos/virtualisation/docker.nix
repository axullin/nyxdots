{
  flake.modules.nixos.docker =
    {
      userName,
      ...
    }:
    {
      virtualisation.docker.enable = true;

      users.users.${userName}.extraGroups = [ "docker" ];
    };
}

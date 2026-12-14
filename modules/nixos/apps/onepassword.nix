{
  flake.modules.nixos.onepassword-nixos =
    { userName, ... }:
    {
      programs._1password.enable = true;
      programs._1password-gui = {
        enable = true;
        polkitPolicyOwners = [ userName ];
      };
    };
}

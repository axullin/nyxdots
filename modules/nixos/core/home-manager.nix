{
  flake.modules.nixos.home-manager-nixos =
    {
      inputs,
      homeManager,
      hostName,
      userName,
      userEmail,
      flakeModules,
      ...
    }:
    {
      imports = [ homeManager.nixosModules.home-manager ];

      home-manager = {
        backupFileExtension = "bak";
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = {
          inherit
            inputs
            hostName
            userName
            userEmail
            flakeModules
            ;
        };
      };
    };
}

{
  flake.modules.nixos.nixpkgs =
    { inputs, ... }:
    {
      nixpkgs = {
        config = {
          allowUnfree = true;
        };
        overlays = builtins.attrValues inputs.self.overlays;
      };
    };
}

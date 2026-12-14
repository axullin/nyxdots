{
  flake.modules.homeManager.spicetify =
    {
      inputs,
      pkgs,
      ...
    }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
    in
    {
      imports = [ inputs.spicetify-nix.homeManagerModules.default ];

      nyx.impermanence.directories = [
        ".config/spicetify"
        ".config/spotify"
        ".cache/spotify"
      ];

      programs.spicetify = {
        enable = true;
        theme = spicePkgs.themes.comfy;
        enabledExtensions = with spicePkgs.extensions; [
          fullAppDisplay
          keyboardShortcut
          shuffle
          trashbin
          loopyLoop
        ];
      };
    };
}

{
  flake.modules.homeManager.notes =
    { pkgs, ... }:
    let
      makeMd = pkgs.stdenvNoCC.mkDerivation {
        pname = "obsidian-make-md";
        version = "1.3.5";

        src = pkgs.fetchFromGitHub {
          owner = "Make-md";
          repo = "makemd";
          rev = "1.3.5";
          hash = "sha256-fRj2D/O1UjYlQrCBiXZ8wCDtPrhr1IlJr/vUs6//iiM=";
        };

        dontBuild = true;

        installPhase = ''
          mkdir -p $out
          cp manifest.json main.js styles.css $out/
        '';
      };
      minimalTheme = pkgs.stdenvNoCC.mkDerivation {
        pname = "obsidian-minimal-theme";
        version = "9.1.4";

        src = pkgs.fetchFromGitHub {
          owner = "kepano";
          repo = "obsidian-minimal";
          rev = "9.1.4";
          hash = "sha256-lI1vSC/2e1qnq0C8EaMkPqhChDYO7IWtLxvks0Qq4rQ=";
        };

        dontBuild = true;

        installPhase = ''
          mkdir -p $out
          cp manifest.json theme.css $out/
        '';
      };
    in
    {
      nyx.impermanence.directories = [ ".config/obsidian" ];

      programs.obsidian = {
        enable = true;
        package = pkgs.obsidian;
        vaults.Notes = {
          target = "Notes";
          settings = {
            communityPlugins = [ makeMd ];
            themes = [ minimalTheme ];
            corePlugins = [
              "backlink"
              "bookmarks"
              "daily-notes"
              "file-explorer"
              "global-search"
              "outline"
              "properties"
              "templates"
              "word-count"
            ];
          };
        };
      };
    };
}

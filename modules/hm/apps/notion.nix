{
  flake.modules.homeManager.notion =
    { pkgs, ... }:
    let
      webClipper =
        pkgs.runCommand "notion-web-clipper"
          {
            nativeBuildInputs = [ pkgs.go-crx3 ];
            src = pkgs.fetchurl {
              url = "https://clients2.google.com/service/update2/crx?response=redirect&prodversion=136.0.0.0&acceptformat=crx2,crx3&x=id%3Dknheggckgoiihginacbkhaalnibhilkk%26installsource%3Dondemand%26uc";
              hash = "sha256-2O0gz6bTQuCGaCyGzeRvabHZnRTTC9/B2WNcswUuhkI=";
            };
          }
          ''
            crx3 unpack "$src" -o "$out"
          '';
    in
    {
      nyx.impermanence.directories = [
        ".config/Notion"
        ".config/notion-electron"
      ];

      home.packages = [ pkgs.notion-electron ];

      xdg.desktopEntries.notion-electron = {
        name = "Notion";
        exec = "${pkgs.notion-electron}/bin/notion-electron --extension ${webClipper}";
        icon = "notion-electron";
        terminal = false;
        categories = [ "Office" ];
      };
    };
}

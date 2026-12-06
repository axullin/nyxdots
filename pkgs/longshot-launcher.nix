{
  appimageTools,
  fetchurl,
  lib,
  makeDesktopItem,
}:
let
  pname = "longshot-launcher";
  version = "2.0.0";

  src = fetchurl {
    url = "https://git-cdn.magicbean.dev/MagicBeanDev/LongshotLauncher/releases/download/v${version}/LongshotLauncher-v${version}-linux-x64.AppImage";
    hash = "sha256-UfkNqqV3TO3xodTsKa5Qd7SkJrd1W8JMYYbudxgJbog=";
  };

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Longshot Launcher";
    genericName = "Nintendo Game launcher";
    comment = "";
    exec = pname;
    categories = [ "Game" ];
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${desktopItem}/share/applications/${pname}.desktop \
      $out/share/applications/${pname}.desktop
  '';

  meta = {
    description = "Build and play Longshot from your own copy of the game";
    homepage = "https://longshot.magicbean.dev/";
    license = lib.licenses.gpl3Plus;
    mainProgram = pname;
    platforms = [ "x86_64-linux" ];
  };
}

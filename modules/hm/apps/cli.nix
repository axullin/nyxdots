{
  flake.modules.homeManager.cli =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        agent-browser
        ast-grep
        btop-rocm
        jq
        tree
        unzip
        unrar
        yazi
        zip
      ];
    };
}

{
  pkgs,
  config,
  repoDir,
  ...
}:
let
  niriConfig = "${repoDir}/home/niri";
in
{
  home.packages = with pkgs; [
    niri
    xwayland-satellite
  ];
  xdg.configFile.niri = {
    source = config.lib.file.mkOutOfStoreSymlink niriConfig;
  };
}

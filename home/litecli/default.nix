{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- cli for sqlite --- #
let
  litecliConfig = "${repoDir}/home/litecli/config";
in
{
  home.packages = with pkgs; [ litecli ];

  xdg.configFile.litecli = {
    source = config.lib.file.mkOutOfStoreSymlink litecliConfig;
    target = "./litecli/config";
  };
}

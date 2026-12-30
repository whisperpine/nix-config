{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- cargo configs --- #
let
  sccacheConfig = "${repoDir}/home/sccache/config";
in
{
  home.packages = with pkgs; [ sccache ];

  xdg.configFile.sccache = {
    source = config.lib.file.mkOutOfStoreSymlink sccacheConfig;
    target = "./sccache/config";
  };
}

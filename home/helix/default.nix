{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- modal text editor --- #
let
  helixConfig = "${repoDir}/home/helix/config.toml";
in
{
  home.packages = with pkgs; [ helix ];
  xdg.configFile.helix = {
    source = config.lib.file.mkOutOfStoreSymlink helixConfig;
    target = "./helix/config.toml";
  };
}

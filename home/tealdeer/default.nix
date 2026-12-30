{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- fast tldr implementation --- #
let
  tealdeerConfig = "${repoDir}/home/tealdeer/config.toml";
in
{
  home.packages = [ pkgs.tealdeer ];

  xdg.configFile.tealdeer = {
    source = config.lib.file.mkOutOfStoreSymlink tealdeerConfig;
    target = "./tealdeer/config.toml";
  };
}

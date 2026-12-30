{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- tui for git --- #
let
  lazygitConfig = "${repoDir}/home/lazygit/config.yml";
in
{
  home.packages = with pkgs; [ lazygit ];

  xdg.configFile.lazygit = {
    source = config.lib.file.mkOutOfStoreSymlink lazygitConfig;
    target = "./lazygit/config.yml";
  };
}

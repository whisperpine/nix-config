{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- shell security guard --- #
let
  tirithConfig = "${repoDir}/home/tirith/policy.yaml";
in
{
  home.packages = with pkgs; [ tirith ];
  xdg.configFile.tirith = {
    source = config.lib.file.mkOutOfStoreSymlink tirithConfig;
    target = "./tirith/policy.yaml";
  };
}

{
  pkgs,
  config,
  repoDir,
  ...
}:
# --- OLAP embedded database --- #
let
  duckdbConfig = "${repoDir}/home/duckdb/.duckdbrc";
in
{
  home.packages = with pkgs; [ duckdb ];
  # "~/.duckdbrc"
  home.file.".duckdbrc".source = config.lib.file.mkOutOfStoreSymlink duckdbConfig;
}

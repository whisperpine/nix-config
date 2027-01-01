{
  pkgs,
  lib,
  config,
  repoDir,
  ...
}:
# --- i18n input method --- #
# The relationship:
#
# Fcitx5 (framework/UI)
# └── fcitx5-rime (addon)
#     └── librime (engine)
#         └── rime-ice + zhwiki/moegirl (schemas + dictionaries)
let
  fcitx5Config = "${repoDir}/home/fcitx5";
  rimeIce = pkgs.rime-ice.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      sed -i '/^  - cn_dicts\/others/a\  - zhwiki\n  - moegirl' $out/share/rime-data/rime_ice.dict.yaml
      grep -q '^  - zhwiki$' $out/share/rime-data/rime_ice.dict.yaml
      grep -q '^  - moegirl$' $out/share/rime-data/rime_ice.dict.yaml
    '';
  });
  rimePackage = pkgs.fcitx5-rime.override {
    rimeDataPkgs = [
      rimeIce
      pkgs.rime-zhwiki
      pkgs.rime-moegirl
    ];
  };
  fcitx5Package = pkgs.kdePackages.fcitx5-with-addons.override {
    addons = with pkgs; [
      kdePackages.fcitx5-configtool
      rimePackage
    ];
  };
in
{
  # Install fcitx5 with add-ons.
  home.packages = [ fcitx5Package ];

  # Symlink config files.
  xdg.configFile.fcitx5 = {
    source = config.lib.file.mkOutOfStoreSymlink fcitx5Config;
  };

  # Symlink Rime config files.
  xdg.dataFile."fcitx5/rime/default.custom.yaml".source =
    config.lib.file.mkOutOfStoreSymlink "${fcitx5Config}/rime/default.custom.yaml";
  xdg.dataFile."fcitx5/rime/rime_ice.custom.yaml".source =
    config.lib.file.mkOutOfStoreSymlink "${fcitx5Config}/rime/rime_ice.custom.yaml";

  # Set environment variables.
  home.sessionVariables = {
    QT_IM_MODULE = "fcitx";
    GTK_IM_MODULE = "fcitx";
    SDL_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
    # GLFW_IM_MODULE = "ibus";
  };

  # Important: deliberately disable this service to prevent fcitx from starting
  # before the wayland composer (e.g. Niri).
  systemd.user.services."app-org.fcitx.Fcitx5@autostart" = lib.mkForce { };

  # The systemd service to auto start fcitx5.
  # Important: fcitx5 should be started AFTER the wayland composer.
  systemd.user.services.fcitx5-daemon = lib.mkForce {
    Unit = {
      Description = "Fcitx5 input method editor";
      After = [ "xdg-desktop-autostart.target" ];
      Wants = [ "xdg-desktop-autostart.target" ];
    };
    Service = {
      ExecStart = "${fcitx5Package}/bin/fcitx5 -r";
      Restart = "on-failure";
      RestartSec = 5;
    };
    Install = {
      WantedBy = [ "xdg-desktop-autostart.target" ];
    };
  };
}

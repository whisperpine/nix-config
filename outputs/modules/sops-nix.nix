{ config, username, ... }:
# ---------- sops-nix configs ---------- #
# NOTE: this module depends on:
# `sops-nix.darwinModules.sops` or `sops-nix.nixosModules.sops`
#
# Secrets are declared by the modules that consume them, so hosts only
# decrypt the secrets they actually use.
let
  homePath = config.users.users."${username}".home;
  keyFile = "${homePath}/.config/sops/age/keys.txt";
in
{
  sops.defaultSopsFile = ../../secrets/encrypted.yaml;
  # This is using an age key that is expected to already be in the filesystem.
  sops.age.keyFile = keyFile;

  # Set system-wide environment variables.
  # Note: changes on these env vars need system reboot to take effect.
  # Note: ./nix-core.nix stores other env vars.
  environment.variables = {
    # This is required to override the default path.
    # https://github.com/getsops/sops?tab=readme-ov-file#23encrypting-using-age
    SOPS_AGE_KEY_FILE = keyFile;
  };
}

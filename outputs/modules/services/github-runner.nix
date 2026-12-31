{
  lib,
  config,
  pkgs,
  hostname,
  ...
}:
# ---------- github-runner configs ---------- #
# Refer to the following NixOS options:
# https://search.nixos.org/options?channel=unstable&query=github-runner
let
  workDir = runner: "/var/lib/github-runner-work/${runner}";
  # Tools needed by workflows running directly on the NixOS host:
  # - glibc.bin provides ldd for mise-action's cache key
  # - gcc/binutils/gnumake provide the C toolchain for Rust crates
  # - curl/xz/zstd/unzip download and extract toolchains
  runnerTools = with pkgs; [
    gcc
    binutils
    glibc.bin
    gnumake
    curl
    xz
    zstd
    unzip
  ];
  chownWorkDir =
    runner:
    pkgs.writeShellScript "github-runner-${runner}-chown-workdir.sh" ''
      chown --reference="$STATE_DIRECTORY" "$HOME"
      chmod 0700 "$HOME"
    '';
  organization =
    { org, index }:
    let
      runner = "${org}-${index}";
    in
    {
      services.github-runners."${runner}" = {
        enable = true;
        replace = true;
        ephemeral = true;
        name = "nixos-${hostname}-${index}";
        tokenFile = config.sops.secrets."github-runner-token/${org}/org".path;
        url = "https://github.com/${org}";
        workDir = workDir runner;
        extraPackages = runnerTools;
      };
      systemd.services."github-runner-${runner}".serviceConfig = {
        ExecStartPre = lib.mkBefore [ "+${chownWorkDir runner}" ];
        Restart = lib.mkForce "always";
      };
      systemd.tmpfiles.rules = [ "d ${workDir runner} 0700 root root -" ];
    };
  whisperpine =
    { repo, index }:
    let
      runner = "whisperpine-${repo}-${index}";
    in
    {
      services.github-runners."${runner}" = {
        enable = true;
        replace = true;
        ephemeral = true;
        name = "nixos-${hostname}-${index}";
        tokenFile = config.sops.secrets."github-runner-token/whisperpine/${repo}".path;
        url = "https://github.com/whisperpine/${repo}";
        workDir = workDir runner;
        extraPackages = runnerTools;
      };
      systemd.services."github-runner-${runner}".serviceConfig = {
        ExecStartPre = lib.mkBefore [ "+${chownWorkDir runner}" ];
        Restart = lib.mkForce "always";
      };
      systemd.tmpfiles.rules = [ "d ${workDir runner} 0700 root root -" ];
    };
in
{
  config = lib.mkMerge [
    {
      # Tokens of GitHub runners.
      sops.secrets."github-runner-token/everbid/org" = { };
      sops.secrets."github-runner-token/whisperpine/business-email" = { };
    }

    # ---------------------- #
    # organization "everbid"
    # ---------------------- #

    (organization {
      org = "everbid";
      index = "0";
    })
    (organization {
      org = "everbid";
      index = "1";
    })
    (organization {
      org = "everbid";
      index = "2";
    })
    (organization {
      org = "everbid";
      index = "3";
    })
    (organization {
      org = "everbid";
      index = "4";
    })

    # --------------------- #
    # personal repositories
    # --------------------- #

    (whisperpine {
      repo = "business-email";
      index = "0";
    })
  ];
}

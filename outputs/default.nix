{ ... }@inputs:
let
  repoDir = "/etc/nixos";
in
{
  # "devShells" environment can be entered by `nix develop`.
  devShells = import ./dev-shells.nix inputs;

  darwinConfigurations = {
    # mac mini.
    "creator" = import ./darwin-desktop.nix (
      inputs
      // {
        inherit repoDir;
        hostname = "creator";
        system = "aarch64-darwin";
      }
    );
  };

  nixosConfigurations = {
    # wsl (windows subsystem for linux).
    "nixos" = import ./linux-wsl.nix (
      inputs
      // {
        inherit repoDir;
        hostname = "nixos";
        system = "x86_64-linux";
      }
    );

    # NixOS desktop x86_64.
    "yunix" = import ./linux-desktop.nix (
      inputs
      // {
        inherit repoDir;
        hostname = "yunix";
        system = "x86_64-linux";
        hardwareModule = ./modules/hardware/yunix.nix;
      }
    );
  };
}

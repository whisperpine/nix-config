input@{
  nixpkgs,
  nixpkgs-stable,
  home-manager,
  sops-nix,
  nix-ld,
  system,
  ...
}:
let
  username = "yusong";
  # Pass non-default args to modules.
  # Caution: DO NOT rename `specialArgs`.
  specialArgs = input // {
    pkgs-stable = import nixpkgs-stable {
      inherit system;
      config.allowUnfree = true;
    };
    # Inhereit variables define above.
    inherit username;
  };
  configuration =
    { pkgs, ... }:
    {
      # Allow unfree software to be installed.
      nixpkgs.config.allowUnfree = true;
      # NixOS release from which stateful data defaults were taken.
      system.stateVersion = "26.11";
      # Install packages in operating system.
      environment.systemPackages = with pkgs; [ neovim ];
      # Provide libraries for unpatched dynamic binaries via nix-ld.
      programs.nix-ld.libraries = with pkgs; [ stdenv.cc.cc.lib ];
    };
in
nixpkgs.lib.nixosSystem {
  # Make inherited variables accessible to modules.
  # Caution: DO NOT rename `specialArgs`.
  inherit specialArgs;
  # Merge modules.
  modules = [
    # This modules id defined above in "let" expression.
    configuration

    ./modules/hardware/server.nix
    ./modules/nix-core.nix
    ./modules/host-users.nix
    ./modules/services/journald.nix
    ./modules/docker.nix

    # "sops-nix" module differs in linux and darwin.
    sops-nix.nixosModules.sops
    ./modules/sops-nix.nix

    # Enable nix-ld system-wide to run dynamic binaries.
    nix-ld.nixosModules.nix-ld

    # Home Manager as a module.
    home-manager.nixosModules.home-manager
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = import ../home/linux-server.nix;
      home-manager.extraSpecialArgs = specialArgs;
    }
  ];
}

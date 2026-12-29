{ ... }:
# ----------  nvidia configs ---------- #
{
  # Enables builds with CUDA support with a nixpkgs wide configuration.
  nixpkgs.config.cudaSupport = true;

  # Expose the NVIDIA/OpenGL driver libraries to CUDA/PyTorch users.
  # NixOS joins list values with ":".
  environment.sessionVariables.LD_LIBRARY_PATH = [ "/run/opengl-driver/lib" ];

  # Nvidia GPU configs.
  hardware.nvidia = {
    # Enable experimental power management through systemd.
    powerManagement.enable = true;
    # Enable kernel modesetting when using the NVIDIA proprietary driver.
    modesetting.enable = true;
    # Use NVIDIA's open kernel modules.
    open = true;
    # Specify a the driver branch. Options:
    # production, new_feature, beta, stable, latest, bleeding_edge, legacy_580, vulkan_beta
    branch = "latest";
  };

  # Force NVIDIA to immediately reuse VRAM buffers freed by niri.
  # https://niri-wm.github.io/niri/Nvidia.html
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-niri-limit-free-buffer-pool.json" = {
    text = builtins.toJSON {
      rules = [
        {
          pattern = {
            feature = "procname";
            matches = "niri";
          };
          profile = "Limit Free Buffer Pool On Wayland Compositors";
        }
      ];
      profiles = [
        {
          name = "Limit Free Buffer Pool On Wayland Compositors";
          settings = [
            {
              key = "GLVidHeapReuseRatio";
              value = 0;
            }
          ];
        }
      ];
    };
  };
}

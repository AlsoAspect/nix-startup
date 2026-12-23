{ pkgs, ... }:

{
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    alacritty     # Super+T
    fuzzel        # Super+D
    swaylock      # Super+Alt+L
    brightnessctl # brightness keys
    playerctl     # media keys
    quickshell
  ];

  wayland.windowManager.niri = {
    enable = true;
    enableDefaultConfig = true;
    # NixOS (desktop.nix) already provides these
    portalPackage = null;
    systemd.enable = false;

    extraConfig = ''
      output "eDP-1" {
          scale 1.75
      }
    '';
  };
}

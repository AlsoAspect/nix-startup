{ pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  programs.git.enable = true;

  # Niri session, portals, keyring
  programs.niri.enable = true;
  security.pam.services.swaylock = { };

  # Intel graphics and firmware (Wi-Fi, audio)
  hardware.enableRedistributableFirmware = true;
  hardware.graphics = {
    enable = true;
    extraPackages = [ pkgs.intel-media-driver ];
  };

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  programs.firefox.enable = true;
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}

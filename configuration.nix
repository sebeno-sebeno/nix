{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos-btw";

  networking.networkmanager.enable = true;
  networking.wireless.enable = true;
  security.polkit.enable = true;
# noctalia
  hardware.bluetooth.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  nixpkgs.config.allowUnfree = true;

  time.timeZone = "America/Santiago";


  i18n.defaultLocale = "en_US.UTF-8";
  console = {
     keyMap = "la-latin1";
   };

 services.xserver = {
 enable = true;

 windowManager.oxwm.enable = true;
 };

 services.displayManager.ly.enable = true;

 services.xserver.xkb.layout = "latam";

#services.pipewire = {
#    enable = true;
#    pulse.enable = true;
# };

services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
};

security.rtkit.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
   services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mad = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

programs.firefox.enable = true;
  services.flatpak.enable = true;

  programs.mango.enable = true;
  services.gvfs.enable = true;
 environment.systemPackages = with pkgs; [
zenity
   wget
   git
   vlc
   file
   alacritty
   inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
 ];

 fonts.packages = with pkgs; [
nerd-fonts.jetbrains-mono
nerd-fonts.iosevka
];

nix.settings.experimental-features = [ "nix-command" "flakes" ];


 system.stateVersion = "26.11"; # Did you read the comment?

}

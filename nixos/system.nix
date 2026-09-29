{ config, lib, pkgs, tg-ws-proxy, ... }:

{

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  #ядро
   boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
   networking.networkmanager.enable = true;
   networking.firewall.enable = false;
  # Set your time zone.
   time.timeZone = "Europe/Moscow";

  # Select internationalisation properties.
   i18n = {
     defaultLocale = "en_US.UTF-8";
     extraLocaleSettings = {
      LC_TIME = "en_GB.UTF-8";
    };
   };
  

    # Define a user account. Don't forget to set a password with ‘passwd’.
   users.users.rozytka = {
     isNormalUser = true;
     extraGroups = [ "wheel" ];
     shell = pkgs.fish;
 };
##swap
    zramSwap = {
     enable = true;
     algorithm = "zstd";
     memoryPercent = 50;
    };
   security.rtkit.enable = true;

  

  system.stateVersion = "26.05"; # Did you read the comment?


nix = { 
 settings = {
  access-tokens = [ "github.com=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" ];

  experimental-features = [ "nix-command" "flakes" ];

  substituters = [
    "https://cache.nixos.org/"
    "https://nix-community.cachix.org/"
     ];
  trusted-public-keys = [
    "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
};
}

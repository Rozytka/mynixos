{ config, lib, pkgs, tg-ws-proxy, inputs, ... }:
{
    environment.systemPackages = with pkgs; [ 
     wget
     unzip
     mako
     discord
     kitty
     fastfetch
     neovim
     fuzzel
     waybar
     awww
     kdePackages.knewstuff
     vesktop  
     telegram-desktop
     tg-ws-proxy.packages.${pkgs.system}.default
     qbittorrent
     grim
     slurp
     wl-clipboard
     cliphist
     flatpak
     inputs.elyprism.packages.${pkgs.system}.prismlauncher   # или .default
   ];
   
   fonts.packages = with pkgs; [
    font-awesome
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
   ];

    programs = {
    
    firefox.enable = true;
    
    git.enable = true;
    
    throne = {
     enable = true;
     tunMode.enable = true;
    };
    
    hyprland = {
     enable = true;
     xwayland.enable = true;
    };

    fish.enable = true;
   
    steam.enable = true;

    uwsm.enable = true;
 
    hyprland.withUWSM = true;
   
   };
}


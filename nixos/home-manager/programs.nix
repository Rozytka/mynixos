{ config, inputs, lib, pkgs, tg-ws-proxy, ... }:
{

  services.cliphist = {
   enable = true;
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 20;
  };

  gtk = {
    enable = true;
    cursorTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
      size = 20;
    };
  };

  home.packages = [
    
  ];

  programs.home-manager.enable = true;
 # programs.lazyvim.enable = true;

}

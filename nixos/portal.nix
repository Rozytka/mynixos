{ config, lib, pkgs, tg-ws-proxy, ... }:

{

xdg.portal = {
     enable = true;
     config = {
       common = {
         default = [ "hyprland" "kde" ];
       };
       hyprland = {
         default = [ "hyprland" "kde" ];
         "org.freedesktop.impl.portal.FileChooser" = "kde";
       };
     };
     extraPortals = [
       pkgs.xdg-desktop-portal-hyprland
       pkgs.kdePackages.xdg-desktop-portal-kde
     ];
   };

}

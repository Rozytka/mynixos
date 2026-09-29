{ input, pkgs, ... }:
{
 imports = [
  ./programs.nix
 ];

 home.username = "rozytka";
 home.homeDirectory = "/home/rozytka";

 home.stateVersion = "26.05";
}


{ config, lib, pkgs, tg-ws-proxy, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      ./app.nix
      ./services.nix
      ./nvidia.nix
      ./portal.nix
      ./system.nix
    ];

 
     
  }

{ config, lib, pkgs, tg-ws-proxy, ... }:

{

    nixpkgs.config.allowUnfree = true;
    hardware.enableRedistributableFirmware = true;

  hardware = {
    graphics = {
     enable = true;
     enable32Bit = true;
    };

 nvidia = {
     modesetting.enable = true;
     open = true;
     package = config.boot.kernelPackages.nvidiaPackages.stable;
     powerManagement.enable = true;
    };
   };

}

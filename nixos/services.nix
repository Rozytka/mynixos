{ config, lib, pkgs, tg-ws-proxy, ... }:

{
services = {
 
 pipewire = {
     enable = true;
     pulse.enable = true;
   };
 desktopManager.plasma6.enable = true;
 displayManager.ly = {
     enable = true;
     settings = {
          session_log = "/dev/null";
	 };
	};

 xserver = {
     enable = true;
     excludePackages = [ pkgs.xterm];
     videoDrivers = [ "modesetting" ];
    };

 zapret-discord-youtube = {
     enable = true;
     configName = "general (ALT9)";
    };

 dbus.enable = true;
};
}

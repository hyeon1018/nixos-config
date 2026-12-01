{ config, pkgs, ... }:

{
  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  programs.evolution = {
    enable = true;
    plugins = [ pkgs.evolution-ews ];
  };

  programs.kdeconnect = {
    enable = true;
    package = pkgs.gnomeExtensions.gsconnect;
  };

  networking.firewall = rec {
    allowedTCPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
    allowedUDPPortRanges = allowedTCPPortRanges;
  };

  environment.gnome.excludePackages = with pkgs; [ gnome-console ];

  #pipewire
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  programs.dconf = {
    profiles = {
      user.databases = [
        {
          settings = {
            "org/gnome/desktop/wm/preferences" = {
              button-layout = ":minimize,maximize,close";
            };
            "org/gnome/desktop/wm/keybindings" = {
              show-desktop = [ "<Super>d" ];
            };
            "org/gnome/desktop/interface" = {
              enable-hot-corners = false;
            };
          };
        }
      ];
    };
  };
}

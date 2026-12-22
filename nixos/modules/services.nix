{ pkgs, ... }:  # ← was missing pkgs
{
  services.blueman.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  security.pam.services.barpyr = { };
  services.spice-vdagentd.enable = true;

  # Steps the clock instead of slewing, so a big Windows RTC offset corrects
  # immediately instead of taking days. (RTC sync itself is handled by the
  # NixOS chrony module already — rtcsync in extraConfig conflicts with it.)
  services.chrony = {
    enable = true;
    extraConfig = ''
      makestep 1.0 -1
    '';
  };

  services.logind = {
    powerKey = "suspend";
    powerKeyLongPress = "poweroff";
    lidSwitch = "suspend";
    lidSwitchDocked = "ignore";
  };

  virtualisation.docker.enable = true;

  virtualisation.docker.daemon.settings = {
    log-driver = "json-file";
  };

  # Epson L3110 (USB). L3110 is only in the v1 escpr driver, not escpr2.
  services.printing = {
    enable = true;
    drivers = [ pkgs.epson-escpr ];
  };

  services.flatpak.enable = true;  # for Sober (Roblox Player), installed via `flatpak install`

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-termfilechooser ];
    config.common = {
      default = [ "hyprland" "gtk" ];
      # yazi as the file picker (config in home-manager/modules/programs.nix)
      "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
    };
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
     jack.enable = true;
  };

  security.rtkit.enable = true;
  services.dbus.enable = true;
  services.gnome.gnome-keyring.enable = true;

  security.pam.services.login.enableGnomeKeyring = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --time-format '%I:%M %p | %A, %B %d, %Y' --greeting 'Welcome to NixOS' --greet-align center --width 70 --window-padding 2 --container-padding 2 --prompt-padding 1 --asterisks --asterisks-char '•' --remember --remember-user-session --cmd start-hyprland";
        user = "greeter";
      };
    };
  };
  
}

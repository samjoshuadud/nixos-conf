{ ... }:
{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

## FOR wl-display

  # The tablet dials RTSP on this port after the direct link comes up.
  # Without it the firewall drops the call and the screen stays black.
  # networking.firewall.allowedTCPPorts = [ 7236 ];
  #
  # # NetworkManager turns on wpa_supplicant with a udev rule that restarts it
  # # whenever a wireless interface appears. Wi-Fi Direct has to create one, so
  # # the restart deletes the tablet peer before the allow prompt is sent.
  # systemd.services.wpa_supplicant.unitConfig.RefuseManualStop = true;
}

{ pkgs, ... }:
let
  mailnotify = pkgs.writers.writePython3Bin "mailnotify" {
    flakeIgnore = [ "E501" ];
  } (builtins.readFile ../../dotfiles/scripts/mailnotify.py);
in
{
  home.packages = [ mailnotify ];

  systemd.user.services.mailnotify = {
    Unit = {
      Description = "Notify on new Gmail messages";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${mailnotify}/bin/mailnotify";
      Environment = "PATH=${pkgs.lib.makeBinPath (with pkgs; [ libsecret libnotify xdg-utils coreutils bash ])}";
      Restart = "always";
      RestartSec = 30;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}

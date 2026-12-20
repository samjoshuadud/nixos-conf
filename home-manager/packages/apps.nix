{ pkgs, zenBrowser, Waylandar, Barpyr, ... }:  # ← add these
{
  home.packages = with pkgs; [
    htop
    swaylock-effects
    tmuxifier
    fzf
    bat
    ripgrep
    fd
    xdg-user-dirs
    pokemon-colorscripts
    lazygit
    lazysql
    google-chrome
    discord
    zenBrowser.packages."${pkgs.system}".default
    Waylandar.packages.x86_64-linux.default
    Barpyr.packages.x86_64-linux.default
    wf-recorder
    swayosd
    awww
    matugen
    fuzzel
    brightnessctl
    cliphist
    playerctl
    ffmpeg
    (writeShellScriptBin "setwall" (builtins.readFile ../../dotfiles/scripts/setwall))
    (writeShellApplication {
      name = "shot";
      runtimeInputs = [ grim slurp wl-clipboard jq libnotify ];
      text = builtins.readFile ../../dotfiles/scripts/shot;
    })
    ncdu
    transmission_4

    virt-viewer

    telegram-desktop
  ];
}

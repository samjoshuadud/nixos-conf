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
    fuzzel
    brightnessctl
    playerctl
    ffmpeg
    ncdu
    transmission_4

    virt-viewer

    telegram-desktop
  ];
}

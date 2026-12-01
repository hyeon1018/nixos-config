{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    qdiskinfo
    winbox4
    libreoffice
    discord
    (bottles.override { removeWarningPopup = true; })
    notion
    librecad
    telegram-desktop
    prismlauncher
  ];
}

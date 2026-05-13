
{ nixpkgs, pkgs, config, lib, username, ... }:
{
  imports = [
    ./shell
    ./fcitx5
    ./zellij
    ./fonts
    ./archive.nix
    ./vscode.nix
  ];

  nixpkgs.config.allowUnfree = true;

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
  };
  home.activation.copyDesktopEntries =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p ~/.local/share/applications

      cp -fL \
        ~/.nix-profile/share/applications/*.desktop \
        ~/.local/share/applications/
    '';

  programs = {
    home-manager.enable = true;

    git = {
      enable = true;
      lfs.enable = true;
      settings.user = {
        name = "yang";
        email = "norepfy@gmail.com";
      };
    };
  };

  home.packages = with pkgs; [
    # dev
    ripgrep
    jq
    fd
    just
    uv
    pyright
    bun
    nodejs_22
    typescript-language-server

    # apps
    firefox
    telegram-desktop
    slack
  ];

  home.stateVersion = "26.05";
}
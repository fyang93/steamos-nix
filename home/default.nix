{ nixpkgs, pkgs, username, ... }:
{
  imports = [
    ./shell
    ./fcitx5
    ./zellij
    ./fonts
    ./archive.nix
    ./vscode.nix
    ./xdg.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  systemd.user.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
  };

  nixpkgs.config.allowUnfree = true;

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
    wechat
    
    # work
    wemeet
    feishu
  ];

  home.stateVersion = "26.05";
}
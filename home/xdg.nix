{ config, lib, ... }:
{
  xdg.enable = true;
  targets.genericLinux.enable = true;

  home.activation.copyDesktopEntries =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p ~/.local/share/applications

      cp -fL \
        ~/.nix-profile/share/applications/*.desktop \
        ~/.local/share/applications/
    '';
}
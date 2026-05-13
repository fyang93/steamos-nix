{ pkgs, ... }:
{
  home.packages = with pkgs; [
    maple-mono.variable
    noto-fonts-color-emoji
    material-icons
    material-design-icons
    font-awesome
    nerd-fonts.symbols-only
    
    # custom fonts
    (stdenvNoCC.mkDerivation {
        name = "my-custom-fonts";
        src = ./.;

        installPhase = ''
          mkdir -p $out/share/fonts/truetype
          find $src -type f \( -iname "*.ttf" -o -iname "*.otf" \) -exec cp {} $out/share/fonts/truetype/ \;
        '';
      })
  ];

  fonts.fontconfig = {
    enable = true;

    defaultFonts = {
      serif = [
        "TsangerJinKai03"
      ];

      sansSerif = [
        "HarmonyOS Sans SC"
      ];

      monospace = [
        "Maple Mono"
        "HarmonyOS Sans SC"
      ];
    };
  };
}
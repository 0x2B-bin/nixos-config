{ self, ... }:
{
  flake.nixosModules.desktop-packages =
    { pkgs, inputs, ... }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {

      imports = [
        inputs.noctalia.nixosModules.default
        inputs.umbriel.nixosModules.default
        inputs.luciole.nixosModules.default
        inputs.spicetify-nix.nixosModules.default
        inputs.sonora.nixosModules.default
      ];

      environment.systemPackages = with pkgs; [
        vesktop
        aseprite
        audacity
        nwg-look
        cinny-desktop
        qFlipper
        obsidian
        networkmanagerapplet
        pavucontrol
        ffmpeg
        glib
        gsettings-desktop-schemas
        mpv
        wireshark
        postman
        obs-studio
        spicetify-cli
        matugen
        wallust
        qbittorrent
        losslesscut-bin
        awww
        (pywal16.override {
          withColorz = true;
          withModernColorthief = true;
          withFastColorthief = true;
          withHaishoku = true;
        })
        niri
        xwayland-satellite
        xdg-desktop-portal-gnome
        xdg-desktop-portal-gtk
        adwaita-icon-theme
        wl-mirror
        wl-clipboard
        wpgtk
        wofi
        brightnessctl
        adw-gtk3
        quickshell
        (self.packages."${pkgs.stdenv.hostPlatform.system}".kitty.override {
          includeTheme = true;
        })
        inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
        inputs.deadlock-mod-manager.packages."${pkgs.stdenv.hostPlatform.system}".default
        #inputs.sable-next.packages."${pkgs.stdenv.hostPlatform.system}".sable-desktop # Add back in later
        inputs.hatsune-miku-cursors.packages."${pkgs.stdenv.hostPlatform.system}".default
        inputs.anicursors.packages."${pkgs.stdenv.hostPlatform.system}".default
      ];

      programs = {
        firefox.enable = true;
        luciole.enable = true;
        niri.enable = true;
        umbriel.enable = true;
        gpu-screen-recorder.enable = true;
        xwayland.enable = true;
        wireshark.enable = true;
        noctalia = {
          enable = true;
          recommendedServices.enable = true;
        };
        sonora = {
          enable = true; 
        };
        spicetify = {
          enable = true;
          theme = {
            name = "comfy";
            src = spicePkgs.themes.comfy.src;
            replaceColors = true;
            injectCss = true;
            overwriteAssets = true;
            injectThemeJs = true;
          };
          colorScheme = "Comfy";
          enabledExtensions = with spicePkgs.extensions; [
            adblockify
            hidePodcasts
          ];
        };
      };

      services.gvfs.enable = true;
    };
}

{
  tags = [ "core" ];
  module =
    {
      self,
      pkgs,
      inputs,
      ...
    }:
    let 
      arkvim = inputs.arkvim.packages."${pkgs.stdenv.hostPlatform.system}".default;
    in
    {
      nixpkgs.config.allowUnfree = true;

      environment.systemPackages = with pkgs; [
        vim
        bluez
        nh
        tack
        git
        lazygit
        arkvim
        zsh
        nushell
        wget
        self.packages."${pkgs.stdenv.hostPlatform.system}".fastfetch
        eza
        proton-vpn-cli
        tokei
        yazi
        bat
        file
        btop
        just
        unzip
        ncdu
        ripgrep
        tailscale
        rtorrent
        samba
        exfatprogs
        rsync
        jq
        dix
        dig
        #self.packages."${pkgs.stdenv.hostPlatform.system}".fhs
        gcc
        gnumake
        tree-sitter
        (python3.withPackages (
          p: with p; [
            requests
            pwntools
          ]
        ))
        nixd
        tmux
        docker
      ];

      environment.shells = with pkgs; [
        nushell
      ];

      programs.zsh.enable = true;
      virtualisation.docker = {
        enable = true;
        logDriver = "json-file";
        daemon.settings = {
          log-opts = {
            max-file = "3";
            max-size = "10m";
          };
        };
      };
    };
}

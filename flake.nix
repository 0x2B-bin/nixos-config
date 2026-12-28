{
  description = "My NixOS Configuration flake";
  outputs =
    {
      self,
    }@args:
    let
      inputs =
        (import ./.tack) {
          overrides = args.tackOverrides or { };
        }
        // {
          inherit self;
        };
      fiterTaggedModules =
        { modulesPath, tags }:
        let
          moduleFilesPath =
            inputs.nixpkgs.lib.filesystem.listFilesRecursive modulesPath
            |> builtins.filter (path: inputs.nixpkgs.lib.strings.hasSuffix ".nix" path);
          filteredModules = builtins.concatMap (
            modulePath:
            let
              e = import modulePath;
            in
            if builtins.any (x: builtins.elem x e.tags) tags then [ e.module ] else [ ]
          ) moduleFilesPath;
        in
        filteredModules;

      mkHost =
        {
          nixosModulesPath,
          homeModulesPath,
          tags,
          specialArgs ? {},
          nixosSystem ? inputs.nixpkgs.lib.nixosSystem,
        }:
        nixosSystem {
          specialArgs = specialArgs;
          modules =
            fiterTaggedModules {
              modulesPath = nixosModulesPath;
              tags = tags;
            }
            ++ [ inputs.home-manager.nixosModules.home-manager ]
            ++ [ ({ config, ... }: {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;

                users."${config.settings.username}" = {
                  home = {
                    username = config.settings.username;
                    homeDirectory = "/home/${config.settings.username}";
                    stateVersion = "25.05";
                  };
                  imports = fiterTaggedModules {
                    modulesPath = homeModulesPath;
                    tags = tags;
                  };
                };
              };
            }) ]
            ++ [ ({ pkgs, ... }: {
              options.settings = {
                username = pkgs.lib.mkOption {
                  type = pkgs.lib.types.str;
                  default = "nate";
                };

                grub-theme = pkgs.lib.mkOption {
                  type = pkgs.lib.types.package;
                  default = inputs.grub-themes.packages.${pkgs.stdenv.hostPlatform.system}.lobo;
                };

                shell = pkgs.lib.mkOption {
                  type = pkgs.lib.types.enum [
                    "zsh"
                    "nushell"
                  ];
                  default = "nushell";
                };
              };
            }) ];
        };
        common = {
          nixosModulesPath = ./modules;
          homeModulesPath = ./home-manager;
          specialArgs = {
            inherit inputs;
            inherit self;
          };
        };
    in
    {
      nixosConfigurations = {
        limbus = mkHost (common // {
          tags = [ "host:limbus" "core" "desktop" "gaming" "security" "disable-ipv6" ];
        });
        yorha = mkHost (common // {
          tags = [ "host:yorha" "core" "desktop" "security" "disbale-ipv6" "gaming" ];
        });
        tailless = mkHost (common // {
          tags = [ "host:tailless" "core" "desktop" "disbale-ipv6" "jellyfin" "kavita" ];
        });
        oracle = mkHost (common // {
          tags = [ "host:oracle" "core" "desktop" "disbale-ipv6" ];
        });
        nazuna = mkHost (common // {
          tags = [ "host:nazuna" "core" "server" "home-assistant" "pihole" ];
        });
        eve = mkHost (common // {
          tags = [ "host:eve" "core" "server" "immich" ];
        });
        angela = mkHost (common // {
          tags = [ "host:angela" "core" "server" "forgejo" ];
          nixosSystem = inputs.nixos-raspberrypi.lib.nixosSystem;
        });
      };
        
      packages = builtins.mapAttrs (system: pkgs: {
        kitty = (import ./packages/kitty/package.nix pkgs).packages.kitty;
        fastfetch = (import ./packages/fastfetch/package.nix pkgs).packages.fastfetch;
      }) inputs.nixpkgs.legacyPackages;
    };
}

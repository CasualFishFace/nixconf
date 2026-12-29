{ moduleWithSystem, ... }: {
  # perSystem = { pkgs, ... }: {
  #   packages.librewolf = pkgs.librewolf;
  # };

  flake.wrappers.librewolf = { pkgs, wlib, ... }: {
    imports = [ wlib.modules.default ];
    options = {};
    config = {
      package = pkgs.librewolf;
    };
  };

  flake.nixosModules.librewolf = moduleWithSystem ({self', ...}:
    {config, lib, ...}:
    {
      options.programs.librewolf = {
        enable = lib.mkEnableOption ''
          Enables Librewolf.
        '';

        package = lib.mkOption {
          default = self'.packages.librewolf;
          type = lib.types.package;
        };
      };
    
      config = {
        programs.librewolf.enable = lib.mkDefault true;
        environment.systemPackages = lib.mkIf (config.programs.librewolf.enable) [
          config.programs.librewolf.package
        ];
      };
    }
  );
}

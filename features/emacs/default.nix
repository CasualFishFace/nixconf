{moduleWithSystem, ...}: {
  flake.wrappers.emacs = {wlib, ...}: {
    imports = [ wlib.wrapperModules.emacs ];
    configFile = /* elisp */ ''
    '';
    emacsPackages = epkgs: with epkgs.melpaPackages; [ evil ];
    userDirectory = "~/.config/emacs";
  };

  flake.nixosModules.emacs = moduleWithSystem ({self', ...}:
    {config, lib, ...}:
    {
    options.programs.emacs = {
      enable = lib.mkEnableOption ''
        Enables Emacs.
      '';

      package = lib.mkOption {
        default = self'.packages.emacs;
        type = lib.types.package;
      };
    };

    config = {
      programs.emacs.enable = lib.mkDefault true;
      environment.systemPackages = lib.mkIf (config.programs.emacs.enable) [
        config.programs.emacs.package
      ];
    };
  });
}

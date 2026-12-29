{moduleWithSystem, ...}: {
  flake.wrappers.emacs = {wlib, ...}: {
    imports = [ wlib.wrapperModules.emacs ];
    configFile = /* elisp */ ''
    '';
  };

  flake.nixosModules.emacs = moduleWithSystem ({self', ...}: {
    programs.emacs = {
      enable = true;
      package = self'.packages.emacs;
    };
  });
}

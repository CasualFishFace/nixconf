{self, mylib, ...}: {
  flake.nixosConfigurations.desktop =
    mylib.mkHost "desktop" (with self.nixosModules; [
      ./_hardware-configuration.nix
      emacs
      gaming
      graphicalSystem
      librewolf
      niri
      noctalia
      nvidia
      spotify
      ({...}: {
        programs.direnv.enable = true;
        programs.direnv.enableZshIntegration = true;
        programs.direnv.nix-direnv.enable = true;
      })
    ]);
}

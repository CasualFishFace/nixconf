{self, mylib, ...}: {
  flake.nixosConfigurations.laptop =
    mylib.mkHost "laptop" (with self.nixosModules; [
      ./_hardware-configuration.nix
      emacs
      gaming
      graphicalSystem
      librewolf
      niri
      noctalia
      ({pkgs, ...}: {
        hardware.bluetooth = {
          enable = true;
          powerOnBoot = true;
          settings = {
            General = {
              Experimental = true;
              FastConnectable = true;
            };
            Policy = {
              AutoEnable = true;
            };
          };
        };
        services.blueman.enable = true;
        environment.systemPackages = with pkgs; [
          bluetuith
        ];
      })
    ]);
}

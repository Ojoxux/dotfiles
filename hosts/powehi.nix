{ config, pkgs, username, dotfilesPath, vitePlus, ... }:
{
  networking.hostName = "powehi";
  users.users.${username}.home = "/Users/${username}";

  imports = [ ../modules/darwin.nix ];

  homebrew.taps = [
    "stablyai/orca"
  ];
  homebrew.casks = [
    "google-chrome"
    "orbstack"
    "1password"
    "wireshark-app"
    "stablyai/orca/orca"
    "tinycast"
    "rex-app"
  ];

  environment.systemPackages = [
    (pkgs.callPackage ../packages/widedock.nix {
      crackGapWidth = config.aerospaceCrackGap.width;
      crackGapStateFile = config.aerospaceCrackGap.stateFile;
      hideDelay = 0.1;
    })
  ];

  aerospaceCrackGap.enable = true;
  aerospaceCrackGap.width = 100;

  system.defaults.CustomUserPreferences."com.superlogical.rex" = {
    "Workspace.terminalFontName" = "OpenMono Nerd";
    "Workspace.terminalFontPointSize" = 14;
    "Workspace.terminalCursorStyle" = "block";
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";
  home-manager.extraSpecialArgs = { inherit username dotfilesPath vitePlus; };
  home-manager.users.${username} = {
    imports = [
      ../profiles/base.nix
      ../profiles/powehi-only.nix
      ../profiles/haskell.nix
      ../profiles/php.nix
      ../profiles/python.nix
      ../profiles/node.nix
      ../profiles/rust.nix
      ../profiles/cloud.nix
      ../profiles/vm.nix
    ];
  };
}

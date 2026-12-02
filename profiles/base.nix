{ lib, pkgs, username, ... }:
let
  openMonoVersion = "1.001";
  openMonoRelease = "https://github.com/anomalyco/openmono/releases/download/v${openMonoVersion}";
  openMono = pkgs.runCommand "openmono-${openMonoVersion}" {
    nativeBuildInputs = [ pkgs.unzip ];
    regular = pkgs.fetchurl {
      url = "${openMonoRelease}/OpenMono-${openMonoVersion}.zip";
      hash = "sha256-lDK1CMseeoOSYmFuaWfFjNr88Y0e9tukbRGsNpVjdHc=";
    };
    nerd = pkgs.fetchurl {
      url = "${openMonoRelease}/OpenMonoNerd-${openMonoVersion}.zip";
      hash = "sha256-HOQfwJ7BgCROzBwV0B2it1X+SRKMR5ZLiiPnYx3A5mc=";
    };
  } ''
    unzip -q "$regular"
    unzip -q "$nerd"

    mkdir -p "$out/share/fonts/truetype"
    install -m644 OpenMono*/ttf/*.ttf "$out/share/fonts/truetype/"

    mkdir -p "$out/share/licenses/openmono" "$out/share/licenses/openmono-nerd"
    cp OpenMono-${openMonoVersion}/OFL.txt "$out/share/licenses/openmono/"
    cp -r OpenMonoNerd-${openMonoVersion}/{OFL.txt,NERD-FONTS.md,licenses} "$out/share/licenses/openmono-nerd/"
  '';
in
{
  home.username = username;
  home.homeDirectory = lib.mkForce "/Users/${username}";
  home.stateVersion = "24.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    git
    git-lfs
    git-wt
    gh
    lazygit
    neovim
    tmux
    fish
    starship
    fzf
    lsd
    ripgrep
    fd
    bat
    jq
    yq-go
    curl
    delta

    go-task

    devbox

    ghostty-bin

    nerd-fonts.hack
    nerd-fonts.blex-mono
    nerd-fonts.fira-code
    openMono
    source-han-code-jp
    ioskeley-mono.standard
    ioskeley-mono.term
  ];

  imports = [
    ../modules/direnv.nix
    ../modules/lsd.nix
    ../modules/bat.nix
    ../modules/starship.nix
    ../modules/tmux.nix
    ../modules/fzf.nix
    ../modules/zoxide.nix
    ../modules/fish.nix
    ../modules/zsh.nix

    ../modules/nvim.nix
    ../modules/zed

    ../modules/git.nix
    ../modules/1password.nix
    ../modules/ghostty.nix
    ../modules/zeno.nix
    ../modules/aerospace/hud.nix
  ];
}

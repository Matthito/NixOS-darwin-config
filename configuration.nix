{
  pkgs,
  inputs,
  ...
}: {
  nix.enable = false;
  system.primaryUser = "matth";

  nixpkgs.config.allowUnfree = true;
  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = [
    pkgs.neovim
    pkgs.alacritty
    pkgs.nmap
    pkgs.cowsay
    pkgs.starship
    pkgs.gh
    pkgs.nerd-fonts.agave
    pkgs.mpd
    pkgs.rmpc
    pkgs.vimPlugins.LazyVim
    pkgs.home-manager
    pkgs.python313Packages.pipx
    pkgs.grc
    pkgs.iterm2
    pkgs.dysk
    pkgs.proton-pass
    pkgs.llmfit
  ];
  
  #console = {
      #font = "put right font here"
      #keyMap = "fr"
   # }


  users.users.matth = {
    name = "matth";
    home = "/Users/matth";
  };
  security.pam.services.sudo_local.touchIdAuth = true;

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Enable alternative shell support in nix-darwin.
  programs.fish.enable = true;

  # Définit fish comme shell de l'utilisateur
  users.users.matth.shell = pkgs.fish;

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
}

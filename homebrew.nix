{ inputs, ... }:
{
  nix-homebrew = {
    enable = true;
    enableRosetta = true;
    user = "matth";
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
    };
    mutableTaps = false;
  };

  homebrew = {
    enable = true;
    casks = [
      "crossover"
      "claude"
      "modrinth"
      "discord"
      "protonvpn"
      "openhuman"
      "docker"
      "nvidia-geforce-now"
      "boosteroid"
      "curseforge"
      "krita"
      "brave-browser"
      "whatsapp"
      "virtualbox"
      "lunar-client"
      "roblox"
      "dysk"
    ];
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "none";
    };
  };
}

{ pkgs, inputs, ... }:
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

  environment.systemPackages = [ pkgs.nodejs ];

  homebrew = {
    enable = true;
    casks = [
      "balenaetcher"
      "crossover"
      "claude"
      "modrinth"
      "discord"
      "protonvpn"
      "docker-desktop"
      "ngrok"
      "boosteroid"
      "krita"
      "whatsapp"
      "utm"
      "mos"
      "ollama-app"
      "obsidian"
      "anki"
      "cmake-app"
      "finetune"
      "roblox"
      "claude-code"
      "steam"
    ];
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "none";
    };
  };
}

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
      "crossover"
      "claude"
      "discord"
      "boosteroid"
      "whatsapp"
      "krita"
      "utm"
      "mos"
      "ollama-app"
      "obsidian"
      "cmake-app"
      "finetune"
      "roblox"
      "claude-code"
      "google-gemini"
      "steam"
    ];
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "none";
    };
  };
}

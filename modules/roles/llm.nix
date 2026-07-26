{ config, lib, pkgs, ... }:

with lib;

{
  config = mkIf (builtins.elem "llm" config.machine.roles) {
    homebrew.casks = [
      # Local LLM runtimes
      "lm-studio"
    ];

    environment.systemPackages = with pkgs; [
      ollama
    ];
  };
}

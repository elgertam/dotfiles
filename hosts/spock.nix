{ ... }:

{
  imports = [ ./shared.nix ];

  machine = {
    roles = [ "personal" "developer" "cad" "llm" ];
    taints = [ ]; # No restrictions
    profile = "full";
    hardware = {
      arch = "aarch64";
      gpu = "apple";
      storage = "large";
    };
  };

  networking.computerName = "spock";

  # Host-specific user configuration
  system.primaryUser = "ame";
  users.users.ame.home = "/Users/ame";

  # Host-specific configuration for development + CAD workstation
  # ARM-specific optimizations could go here
}

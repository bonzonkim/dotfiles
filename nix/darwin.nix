{ pkgs, username, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.primaryUser = username;
  users.users.${username}.home = "/Users/${username}";
  programs.zsh.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.hack
    nerd-fonts.meslo-lg
    sketchybar-app-font
  ];

  # yabai, skhd, sketchybar read their config from ~/.config
  services.yabai.enable = true;
  services.skhd.enable = true;
  services.sketchybar = {
    enable = true;
    extraPackages = with pkgs; [
      ifstat-legacy
      jq
      yabai
    ];
  };

  # sketchybar takes the place of the menu bar
  system.defaults.NSGlobalDomain._HIHideMenuBar = true;

  system.stateVersion = 7;
}

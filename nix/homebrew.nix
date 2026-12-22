{
  homebrew = {
    enable = true;

    # Not packaged in nixpkgs
    brews = [
      "narugit/tap/smctemp"
      "pg83/tap/shitty"
    ];

    casks = [
      "antigravity"
      "aws-vpn-client"
      "brave-browser"
      "codex-app"
      "codingnoye/tap/gksdud"
      "comet"
      "discord"
      "ghostty"
      "karabiner-elements"
      "keyboardcleantool"
      "logi-options+"
      "obsidian"
      "orbstack"
      "sf-symbols"
      "slack"
      "spotify"
      "tinycast"
      "wezterm"
      "zed"
    ];
  };
}

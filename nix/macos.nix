{ lib, username, ... }:
let
  shortcut = enabled: parameters: {
    inherit enabled;
    value = {
      inherit parameters;
      type = "standard";
    };
  };
  toggles =
    enabled: ids: lib.genAttrs (map toString ids) (_: { inherit enabled; });
in
{
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleShowAllExtensions = true;
      _HIHideMenuBar = true;

      # Keyboard
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      ApplePressAndHoldEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;

      # Pointer
      "com.apple.trackpad.scaling" = 3.0;
      "com.apple.mouse.tapBehavior" = 1;
      AppleEnableMouseSwipeNavigateWithScrolls = false;
      AppleEnableSwipeNavigateWithScrolls = false;
    };
    ".GlobalPreferences"."com.apple.mouse.scaling" = 3.0;

    trackpad = {
      Clicking = true;
      TrackpadRightClick = true;
      TrackpadThreeFingerDrag = true;
      TrackpadThreeFingerHorizSwipeGesture = 0;
      TrackpadThreeFingerVertSwipeGesture = 0;
      TrackpadFourFingerHorizSwipeGesture = 2;
      TrackpadFourFingerVertSwipeGesture = 2;
    };
    magicmouse.MouseButtonMode = "TwoButton";

    dock = {
      autohide = true;
      mineffect = "scale";
      show-recents = false;
      tilesize = 46;
      # 1 disables the hot corner
      wvous-br-corner = 1;
      persistent-apps = [
        "/Applications/WezTerm.app"
        "/Applications/Brave Browser.app"
        "/System/Applications/System Settings.app"
        "/Applications/Slack.app"
        "/System/Applications/Mail.app"
      ];
      persistent-others = [
        {
          folder = {
            path = "/Users/${username}/Downloads";
            arrangement = "date-added";
            showas = "fan";
          };
        }
      ];
    };

    finder = {
      FXPreferredViewStyle = "Nlsv";
      NewWindowTarget = "Recents";
      ShowPathbar = true;
      ShowStatusBar = false;
      ShowHardDrivesOnDesktop = false;
      ShowExternalHardDrivesOnDesktop = true;
      ShowRemovableMediaOnDesktop = true;
    };

    WindowManager = {
      EnableTiledWindowMargins = false;
      HideDesktop = true;
    };

    menuExtraClock = {
      ShowAMPM = true;
      ShowDate = 0;
      ShowDayOfWeek = true;
    };
    controlcenter.BatteryShowPercentage = false;

    loginwindow.GuestEnabled = false;
    SoftwareUpdate.AutomaticallyInstallMacOSUpdates = true;

    CustomUserPreferences = {
      NSGlobalDomain = {
        "com.apple.scrollwheel.scaling" = 0.75;
        "com.apple.trackpad.scrolling" = 0.3125;
      };

      "com.apple.HIToolbox".AppleEnabledInputSources = [
        {
          InputSourceKind = "Keyboard Layout";
          "KeyboardLayout ID" = 252;
          "KeyboardLayout Name" = "ABC";
        }
        {
          "Bundle ID" = "com.apple.inputmethod.Korean";
          "Input Mode" = "com.apple.inputmethod.Korean.2SetKorean";
          InputSourceKind = "Input Mode";
        }
        {
          "Bundle ID" = "com.apple.inputmethod.Korean";
          InputSourceKind = "Keyboard Input Method";
        }
        {
          "Bundle ID" = "com.apple.CharacterPaletteIM";
          InputSourceKind = "Non Keyboard Input Method";
        }
        {
          "Bundle ID" = "com.apple.PressAndHold";
          InputSourceKind = "Non Keyboard Input Method";
        }
      ];

      "com.apple.symbolichotkeys".AppleSymbolicHotKeys =
        # Accessibility: zoom, contrast, invert colors
        toggles false (lib.range 15 26)
        # Move between Spaces
        // toggles true (lib.range 79 82)
        // {
          # Previous input source: F19
          "60" = shortcut true [
            65535
            80
            8388608
          ];
          # Next input source: Ctrl+Option+Space
          "61" = shortcut true [
            32
            49
            786432
          ];
          # Spotlight search: Cmd+Space
          "64" = shortcut false [
            32
            49
            1048576
          ];
          # Finder search window: Cmd+Option+Space
          "65" = shortcut false [
            32
            49
            1572864
          ];
          # Dictation
          "164" = shortcut false [
            65535
            65535
            0
          ];
        };
    };
  };

  # nix-darwin has no per-power-source or per-host options for these
  system.activationScripts.postActivation.text = ''
    pmset -a displaysleep 0
    pmset -b sleep 1
    pmset -c sleep 0
    sudo --user=${username} --set-home defaults -currentHost write com.apple.controlcenter AirplayReceiverEnabled -bool false
  '';
}

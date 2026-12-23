{
  config,
  lib,
  pkgs,
  username,
  ...
}:
let
  dotfiles = "${config.home.homeDirectory}/bonzonkim/github.com/dotfiles";
  # Links to the checkout, not the store, so apps can write their config
  link = path: { source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}"; };
in
{
  home = {
    inherit username;
    homeDirectory = "/Users/${username}";
    stateVersion = "27.05";
  };

  home.packages = with pkgs; [
    # Shell and files
    bat
    bottom
    fastfetch
    fzf
    ripgrep
    rtk
    tailspin
    tmux
    tree
    herdr
    mole-cleaner

    # Editor and git
    neovim
    gh
    git
    gnupg
    hub
    lazygit
    tig

    # Kubernetes and AWS
    argocd
    awscli2
    eksctl
    k9s
    kind
    krew
    kubectx
    kubernetes-helm
    kustomize
    ssm-session-manager-plugin
    telepresence2

    # Containers and VMs
    act
    colima
    lazydocker
    podman
    qemu

    # HTTP, network and load testing
    doggo
    hey
    httpie
    hurl
    ifstat-legacy
    k6

    # Data
    iredis
    jq
    postgresql
    pgcli
    yq-go

    # Development
    actionlint
    asdf-vm
    bun
    cocoapods
    lua
    pipx
    uv
    xcodegen

    # Apps
    crush
    himalaya
    hugo
    imagemagick
    opencode
  ];

  xdg.configFile = lib.genAttrs [
    "ghostty"
    "karabiner"
    "nvim"
    "sketchybar"
    "skhd"
    "tig"
    "wezterm"
    "yabai"
  ] link;

  # Upstream binary needs Homebrew pcre2, the nixpkgs build does not
  xdg.dataFile."nvim/nix/codesnap.nvim".source = pkgs.vimPlugins.codesnap-nvim;

  home.activation.defaultBrowser = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${pkgs.defaultBrowser}/bin/defaultbrowser browser
    '';

  home.file = {
    ".spaceshiprc.zsh" = link ".spaceshiprc.zsh";
    ".tmux.conf" = link ".tmux.conf";
    ".tool-versions" = link "asdf/.tool-versions";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
  programs.zoxide.enable = true;
  programs.pay-respects = {
    enable = true;
    options = [
      "--alias"
      "fuck"
    ];
  };

  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    history = {
      size = 50000;
      save = 50000;
      extended = true;
    };
    autosuggestion = {
      enable = true;
      highlight = "fg=#727169";
    };
    syntaxHighlighting.enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "fzf"
      ];
    };
    shellAliases = {
      vi = "nvim";
      vim = "nvim";
      k = "kubectl";
      cat = "bat";
      port = "lsof -PiTCP -sTCP:LISTEN";
      yre = "launchctl kickstart -k gui/$(id -u)/org.nixos.yabai";
      eks = "eksctl";
      ob = "cd ~/Library/Mobile\\ Documents/iCloud~md~obsidian/Documents/obsidian-git && nvim .";
    };
    sessionVariables = {
      BAT_THEME = "ansi";
      CLAUDE_BIN_PATH = "$HOME/.local/bin/claude";
    };
    profileExtra = ''
      [ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
      source ~/.orbstack/shell/init.zsh 2>/dev/null || :
    '';
    initContent = ''
      source ${pkgs.spaceship-prompt}/lib/spaceship-prompt/spaceship.zsh
      source ${./zshrc.zsh}
    '';
  };
}

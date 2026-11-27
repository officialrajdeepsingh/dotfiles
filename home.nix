{
  pkgs,
  inputs,
  system,
  ...
}:
{

  imports = [
    ./programs
  ];

  programs = {
    zoxide = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
    };
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
  };

  home = {
    username = "officialrajdeepsingh";
    homeDirectory = "/home/officialrajdeepsingh";
  };

  # This value determines the Home Manager release that your configuration is compatible with. This helps avoid breakage when a new Home Manager release introduces backwards incompatible changes. You should not change this value, even if you update Home Manager. If you do want to update the value, then make sure to first check the Home Manager release notes.
  home.stateVersion = "23.11"; # Please read the comment before changing.

  # Allow to install unfree package in nixos.
  nixpkgs.config.allowUnfree = true;

  # Using mismatched versions nixos and home manager.
  home.enableNixpkgsReleaseCheck = false;

  home.packages = with pkgs; [

    # Password Manager
    pass

    # Video editor
    kdePackages.kdenlive
    frei0r # Optional: for additional effects in kdenlive

    # Screen record
    obs-studio

    # Ghost CMS
    # ghost-cli # Message: Ghost v6.46.0 is not compatible with the current Node version. Your node version is 24.15.0, but Ghost v6.46.0 requires ^22.18.0
    # sqlite

    # Genrate screenshort/videos for nerd-fonts-installer
    vhs
    shellcheck # for bash

    # Chatgpt
    codex

    ## Editor
    zed-editor
    vscode
    inputs.antigravity-nix.packages.${system}.google-antigravity-cli
    inputs.antigravity-nix.packages.${system}.google-antigravity-ide

    ## vscode
    ripgrep # for Todo-Tree vscode extenstion
    ## Image editor
    gradia

    ## Password manager
    gnome-secrets

    ## Build Environments
    devbox
    devenv
    socat
    bubblewrap

    ## Kubernetes
    kubectl

    ## nixos docs
    nixos-render-docs

    ## Rest API
    insomnia

    ## Database and CLI (install for https://www.openstatus.dev )
    turso-cli

    ## Browser
    google-chrome
    tor-browser
    brave
    firefox

    ## Language
    rustup
    gcc
    lua
    zig
    # Install python and python setuptools
    (python3.withPackages (
      ps: with ps; [
        pip
        setuptools
      ]
    ))
    uv # https://docs.astral.sh/uv/
    nixfmt # NixOS language format code

    ## JavaScript
    fnm # mange the nodejs version
    deno
    bun
    yarn
    pnpm

    ## Terminal
    lazygit
    warp-terminal

    ## Utility
    appimage-run
    git
    git-lfs # Git extension
    gh
    act
    unzip
    curl
    unzip
    wget
    ffmpeg_7
    yt-dlp
    jq
    fd
    ripgrep
    fzf
    bat
    pkg-config
    gobject-introspection

    # Rust packages
    # dioxus-cli

    ## Utility Command
    xclip
    tree
    glow
    nixpacks

    # Writting
    languagetool

    ## to run AI modal with google colab
    ngrok

    # Gnome Application
    gnome-tweaks
    wordbook

    ## others
    openssl
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage plain files is through 'home.file'.

  home.file = {
    # Building this configuration will create a copy of 'dotfiles/screenrc' in the Nix store. Activating the configuration will then make '~/.screenrc' a symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;
    # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through 'home.sessionVariables'. If you don't want to manage your shell through Home Manager then you have to manually source 'hm-session-vars.sh' located at  either.

  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  # or
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  # or
  #  /etc/profiles/per-user/officialrajdeepsingh/etc/profile.d/hm-session-vars.sh

  # Fix: [ERROR] The configured global bin directory "/home/officialrajdeepsingh/.local/share/pnpm/bin" is not in PATH Run "pnpm setup" to update your shell configuration.
  home.sessionVariables = {
    EDITOR = "code";
    PNPM_HOME = "$HOME/.local/share/pnpm";
  };

  home.sessionPath = [
    "$HOME/.local/share/pnpm"
    "$HOME/.cargo/bin"
  ];
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}

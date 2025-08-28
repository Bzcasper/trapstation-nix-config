{ inputs, lib, config, pkgs, ... }: {
  imports = [
    ./common.nix
    ./ubuntu-dev-env-minimal.nix  # Ubuntu 25.04 minimal development environment
    ./tmux
    # Commenting out potentially problematic modules for initial setup
    # ./devspaces-host
    # ./linkpearl
    # ./security-tools
    # ./gmailctl
  ];

  home = {
    homeDirectory = "/home/admin_bobby";

    packages = with pkgs; [
      # Core utilities for Ubuntu development environment
      file
      unzip
      dmidecode
      gcc
      git
      curl
      wget
      htop
      tree
      jq
      # Claude Code CLI development tools
      shellcheck
      ripgrep
      fd
      bat
      # System administration tools
      lsof
      tcpdump
    ];
  };

  programs.zsh.shellAliases.update = "home-manager switch --flake \".#admin_bobby@trapstation\"";

  systemd.user.startServices = "sd-switch";
}

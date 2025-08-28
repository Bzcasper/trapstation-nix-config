{ inputs, lib, config, pkgs, ... }: {
  # Minimal Ubuntu 25.04 development environment packages
  
  home.packages = with pkgs; [
    # Essential development tools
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
    
    # Programming languages  
    go
    
    # Archive tools
    unzip
    zip
  ];

  # Minimal program configurations
  programs = {
    go.enable = true;
    
    ssh = {
      enable = true;
      controlMaster = "auto";
      controlPersist = "1h";
    };
  };

  # Minimal environment variables
  home.sessionVariables = {
    EDITOR = lib.mkDefault "vim";
    CLAUDE_CONFIG_PATH = "/home/admin_bobby/.claude";
  };
}
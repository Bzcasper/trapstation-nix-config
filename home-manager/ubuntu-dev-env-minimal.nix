{ inputs, lib, config, pkgs, ... }: {
  # Minimal Ubuntu 25.04 development environment packages
  
  home.packages = with pkgs; [
    # Essential development tools
    git
    curl
    wget
    htop
    btop
    tree
    jq
    yq-go
    
    # Claude Code CLI development tools
    shellcheck
    ripgrep
    fd
    bat
    eza
    fzf
    
    # Programming languages  
    go
    python3
    
    # Development utilities
    gh  # GitHub CLI
    age # Encryption
    
    # Archive and compression tools
    unzip
    zip
    gzip
    
    # Network tools
    lsof
    tcpdump
    
    # Build tools
    gnumake
    gcc
    
    # Text processing
    gnugrep
    gnused
    gawk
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
    
    # Development paths
    NIX_PATH = "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos";
    
    # Google Cloud / AI tools paths
    GOOGLE_CLOUD_SDK_PATH = "$HOME/google-cloud-sdk";
    GEMINI_CLI_PATH = "$HOME/.npm-global/bin";
    
    # Optimize for development
    PYTHONDONTWRITEBYTECODE = "1";
    PYTHONUNBUFFERED = "1";
  };
  
  # Shell aliases for productivity
  home.shellAliases = {
    # Enhanced ls
    ll = "eza -l --git";
    la = "eza -la --git";
    lt = "eza --tree";
    
    # Git shortcuts
    gs = "git status";
    ga = "git add";
    gc = "git commit";
    gp = "git push";
    gl = "git pull";
    
    # System shortcuts  
    ".." = "cd ..";
    "..." = "cd ../..";
    grep = "rg";
    cat = "bat";
    
    # Nix shortcuts
    rebuild = "cd ~/nix-config && nix run home-manager/release-24.11 -- switch --flake '.#admin_bobby@trapstation' --impure";
    
    # Google Cloud / AI tools
    gcloud = "$HOME/google-cloud-sdk/bin/gcloud";
    gemini = "$HOME/.npm-global/bin/gemini";
  };
}
# Ubuntu 25.04 Nix Configuration for trapstation

A complete Nix + Home Manager configuration tailored for Ubuntu 25.04 development environment with Claude Code CLI integration.

## System Information

- **Host**: trapstation  
- **User**: admin_bobby
- **OS**: Ubuntu 25.04 (Plucky Platypus)
- **Architecture**: x86_64-linux

## Features

### 🔧 Development Environment
- **Nix Package Manager** with Home Manager for declarative configuration
- **Programming Languages**: Go, Python (system), with proper toolchains
- **Development Tools**: git, gh (GitHub CLI), shellcheck, ripgrep, fd, bat, eza, fzf
- **System Tools**: htop, btop, tree, jq, age, lsof, tcpdump, gcc, make
- **Enhanced Shell**: Zsh with productivity aliases and optimized environment

### 🎯 Claude Code CLI Integration
- **Preserved Original Setup**: All existing claude-hooks functionality maintained
- **Quality Validation**: Automatic code quality checks (function length, nesting depth, line length)
- **Package Age Checking**: Prevents use of outdated npm/yarn packages
- **Task Completion Notifications**: Integration with notification systems
- **Custom Hook Configuration**: Tailored for development workflow

### 🚀 Productivity Features
- **Enhanced Aliases**: `ll` (eza -l --git), `gs` (git status), `rebuild` (system update)
- **Google Cloud SDK**: Preserved gcloud and gemini CLI integration
- **Path Management**: Optimized PATH with Nix, local bins, and development tools
- **Environment Variables**: Python optimization, Claude config, and development paths

## Quick Start

### Initial Setup
```bash
# Clone this repository
git clone <your-repo-url> ~/nix-config
cd ~/nix-config

# Install Nix (if not already installed)
curl -L https://nixos.org/nix/install | sh

# Source Nix environment
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

# Apply configuration
nix run home-manager/release-24.11 -- switch --flake ".#admin_bobby@trapstation" --impure
```

### Daily Usage
```bash
# Update system configuration
rebuild

# Or manually
cd ~/nix-config && nix run home-manager/release-24.11 -- switch --flake ".#admin_bobby@trapstation" --impure
```

## File Structure

```
nix-config/
├── flake.nix                    # Main flake configuration
├── home-manager/
│   ├── common.nix              # Common Home Manager settings
│   ├── ubuntu-dev-env-minimal.nix  # Ubuntu-specific development environment
│   ├── headless-x86_64-linux.nix   # Linux headless configuration
│   └── hosts/
├── hosts/
│   └── trapstation/
│       └── default.nix         # Host-specific configuration
└── scripts/
    └── ubuntu-claude-integration.sh  # Claude integration helper
```

## Key Configuration Files

### Claude Code CLI
- **Location**: `~/.claude/`
- **Settings**: `~/.claude/settings.json` (preserved original)
- **Hooks**: `~/.claude/hooks/` (all original functionality maintained)

### Shell Environment
- **Zsh Config**: `~/.zshrc` (preserved original with Oh My Zsh)
- **Environment**: `~/.zshenv` (enhanced with Nix integration)

### Package Management
- **Nix Packages**: Managed through Home Manager configuration
- **System Packages**: Ubuntu packages via apt (unchanged)
- **Development Tools**: Provided by Nix for isolation and reproducibility

## Available Commands

### Development
```bash
go version          # Go toolchain
git --version       # Git
gh --version        # GitHub CLI
btop               # Enhanced system monitor
eza -la --git      # Enhanced ls with git status
rg "pattern"       # ripgrep search
```

### System Management
```bash
rebuild            # Update Nix configuration
nix-collect-garbage # Clean up unused packages
home-manager news  # Check Home Manager updates
```

### Google Cloud / AI
```bash
gcloud auth list   # Google Cloud authentication
gemini --help      # Gemini CLI (if configured)
```

## Customization

### Adding New Packages
Edit `home-manager/ubuntu-dev-env-minimal.nix`:
```nix
home.packages = with pkgs; [
  # Add your packages here
  neovim
  tmux
];
```

### Adding Shell Aliases
Edit `home-manager/ubuntu-dev-env-minimal.nix`:
```nix
home.shellAliases = {
  myalias = "my-command";
};
```

### Environment Variables
Edit `home-manager/ubuntu-dev-env-minimal.nix`:
```nix
home.sessionVariables = {
  MY_VAR = "my-value";
};
```

## Troubleshooting

### Package Conflicts
If you encounter package conflicts during rebuild:
1. Check for duplicate packages across modules
2. Use `lib.mkForce` or `lib.mkDefault` for conflicting options
3. Consider removing packages provided by other modules

### Path Issues
Ensure your `~/.zshenv` properly loads:
```bash
# Check if Nix is in PATH
which nix

# Reload shell environment
exec zsh
```

### Claude Hooks Not Working
Verify hook configuration:
```bash
cat ~/.claude/settings.json
ls -la ~/.claude/hooks/
```

## Architecture Decisions

### Why Home Manager Standalone?
- Ubuntu 25.04 system (not NixOS)
- Preserves system package manager (apt)
- Provides declarative user environment
- Maintains integration with existing Ubuntu tools

### Why Preserve Original Claude Setup?
- Existing claude-hooks system was already working perfectly
- Custom quality validation and notification systems
- Avoid disrupting established development workflow
- Maintain compatibility with existing projects

### Package Selection Philosophy
- Essential development tools via Nix for consistency
- Avoid conflicts with system Python/Node.js
- Focus on tools that benefit from Nix's reproducibility
- Preserve existing Google Cloud SDK and Gemini CLI setup

## Contributing

1. Make changes to configuration files
2. Test with `rebuild` command
3. Commit changes with descriptive messages
4. Ensure all functionality remains working

## Support

This configuration is specifically tailored for:
- Ubuntu 25.04 on trapstation host
- admin_bobby user environment
- Claude Code CLI development workflow
- Nix + Home Manager package management

For issues or questions, check the troubleshooting section above.
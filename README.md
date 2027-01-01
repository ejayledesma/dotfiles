# dotfiles

Personal configuration files for development environments.

## 📁 Structure

```
├── bash/        - Bash shell configuration
├── git/         - Git configuration
├── opencode/    - OpenCode agent configuration
├── perl/        - Perl configuration
├── tmux/        - Tmux configuration
├── vim/         - Vim configuration
└── zsh/         - Zsh shell configuration
```

## 📝 Configuration Files

### Bash
- **`.bashrc`** - Bash shell initialization and environment setup
- **`.profile`** - Profile settings for login shells

### Git
- **`.gitconfig`** - Git personal configuration (aliases, user settings, etc.)

### OpenCode

OpenCode is an AI-powered development assistant that helps with coding tasks.

**Configuration Files:**
- **`opencode.json`** - OpenCode configuration (model, providers, compaction)
- **`AGENTS.md`** - Global instructions for OpenCode agents

**Model Configuration:**
- Set your preferred model in `opencode.json` (e.g., `lmstudio/qwen3.5-9b-mlx`)
- Configure timeouts and context limits for provider setup
- Set up compaction rules for managing conversation history

**Available Agents:**
- **explore** - Fast search agent for broad codebase searches
- **general** - General-purpose agent for complex tasks
- **subagents** - Specialized agents (build, explore, general)

### Perl
- **`.perltidyrc`** - Perl code formatter configuration

### Tmux
- **`.tmux.conf`** - Terminal multiplexer customization

### Vim
- **`.vimrc`** - Vim editor configuration

### Zsh
- **`.zshrc`** - Zsh shell initialization and environment setup

## 🚀 Installation

**For Zsh users:**
```bash
git clone <repository>
cd dotfiles
eval "$(./install.sh)"
```

**For Bash users:**
```bash
git clone <repository>
cd dotfiles
source ./bash/install.sh
```

**For OpenCode:**
```bash
# Copy configuration to project directory
cp opencode/opencode.json /path/to/opencode
```

## 📖 Usage

### Shell Configuration
Each shell directory contains configuration files that can be linked to your home directory:

```bash
# Example for Zsh
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/.dotfiles/zsh/.zprofile ~/.zprofile
ln -s ~/.dotfiles/bash/.bashrc ~/.bashrc
```

### OpenCode Configuration
OpenCode configuration is typically set up from the project directory:

```bash
# Copy configuration to project directory
cp opencode/opencode.json ~/.opencode/config.json
```

## 🛠️ Development

Make changes to the configuration files and symlink them to your home directory. Adjust settings as needed for your environment.

## 📝 Notes

- Configuration files are customizable and should be adapted to your preferences
- Some files may contain environment-specific paths that should be updated
- Backup your existing configuration files before applying changes

---

*Last updated: January 2027*

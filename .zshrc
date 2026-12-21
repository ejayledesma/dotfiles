# Set up an awesome prompt
# Git branch function
function parse_git_branch() {
  git branch 2> /dev/null | sed -n -e 's/^\* \(.*\)/%F{yellow}(\1)%f/p'
}


# ==========================================
# LOCAL AI - OLLAMA SERVICES
# CLI server (via ollama serve) + optional GUI
# Mac mini M4 - 24GB RAM
# to use 32K context = 32768
# to use 64K context = 65536
# ==========================================
# Workflow:
#   ollama-start [context]   - Start Ollama server (default: 64K)
#   ollama-stop              - Stop Ollama server
#   ollama-status            - Show Ollama status
#   ollama-code              - Start OpenCode with local AI
#   ollama-pull <model>      - Download a model
#   ollama-remove <model>    - Delete a model
#   ollama-gui               - Launch Ollama GUI (optional)
# ==========================================

ollama-start() {
    local CONTEXT_LENGTH="${1:-65536}"
    
    # Translate to numeric values
    case "$CONTEXT_LENGTH" in
        16K|16k|16) CONTEXT_LENGTH=16384 ;;
        32K|32k|32) CONTEXT_LENGTH=32768 ;;
        64K|64k|64) CONTEXT_LENGTH=65536 ;;
        *) 
            echo "Error: Invalid context length '$CONTEXT_LENGTH'."
            echo "  Valid options: 16K, 32K, 64K or 16384, 32768, 65536"
            return 1
            ;;
    esac
    
    # Set environment variables
    launchctl setenv OLLAMA_CONTEXT_LENGTH "$CONTEXT_LENGTH"
    launchctl setenv OLLAMA_KEEP_ALIVE 1h
    launchctl setenv OLLAMA_NUM_PARALLEL 1
    launchctl setenv OLLAMA_MAX_LOADED_MODELS 1
    launchctl setenv OLLAMA_MAX_QUEUE 32

    # Start server only if not already running
    if ! curl -fsS http://localhost:11434/api/tags >/dev/null 2>&1; then
        ollama serve &
        disown
    fi

    # Wait for server to be ready
    for i in {1..30}; do
        if curl -fsS http://localhost:11434/api/tags >/dev/null; then
            echo "✓ Ollama server ready with ${CONTEXT_LENGTH} context"
            return 0
        fi
        sleep 1
    done
    
    echo "✗ Ollama server failed to start"
    return 1
}

ollama-stop() {
    echo "Stopping Ollama..."
    pkill -9 ollama 2>/dev/null
    echo "✓ Ollama stopped"
}

ollama-status() {
    echo "=== Ollama Environment ==="
    echo "Context: $(launchctl getenv OLLAMA_CONTEXT_LENGTH)"
    echo "Keep Alive: $(launchctl getenv OLLAMA_KEEP_ALIVE)"
    echo "Parallel: $(launchctl getenv OLLAMA_NUM_PARALLEL)"
    echo "Max Loaded Models: $(launchctl getenv OLLAMA_MAX_LOADED_MODELS)"
    echo "Max Queue: $(launchctl getenv OLLAMA_MAX_QUEUE)"

    echo ""
    echo "=== Loaded Models ==="
    command ollama ps
}

ollama-code() {
    ollama launch opencode --model qwen3.5:9b
}

# Pull (download) a model
function ollama-pull() {
    local model="$1"
    shift
    echo "Pulling model: $model"
    ollama pull "$@"
    echo "✓ Model downloaded!"
}

# Remove (delete) a model
function ollama-remove() {
    local model="$1"
    shift
    echo "Removing model: $model"
    ollama rm "$@"
    echo "✓ Model removed!"
}

# Ollama GUI (optional - for accessing the GUI when needed)
alias ollama-gui="open -a Ollama"

# Ollama functions end ======================



# ==========================================
# LOCAL AI ALTERNATIVE
# LM Studio (optional, for users who prefer it over Ollama)
#
# lms-start
# cd <project-dir>
# lms-code
# lms-status
# lms-stop
# ==========================================
alias lms-start="lms server start"

# Stop LM Studio server
alias lms-stop="lms server stop"

# List downloaded models
alias lms-models="lms ls"

# OpenCode status
alias lms-status="lms ps"

# Start OpenCode
alias lms-code="opencode"

# Open project and start OpenCode
lms-project() {
  cd "$1" && opencode
}

# LM Studio aliases end =====================

autoload -Uz colors
colors

setopt PROMPT_SUBST

# Colorful prompt
export PROMPT='%F{green}%n%f%F{white}@%f%F{blue}%m%f:%F{green}%~%f $(parse_git_branch) %# '


# More user-friendly
alias ll="ls -alh --color=auto"
alias ty="cat"
alias tdir="ll -t -r"
alias cls="clear"

# Directory navigation
alias ..="cd .."
alias ..2="cd ../.."
alias ..3="cd ../../.."
alias ..4="cd ../../../.."
alias ..5="cd ../../../../.."
alias cd..='cd ..'

# To easily empty a file
alias empty='cat /dev/null >'



export PATH="/opt/homebrew/bin:$PATH"

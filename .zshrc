# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git history-substring-search zsh-autosuggestions docker-compose macos)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias bwp="bin/vite dev || bin/webpack-dev-server || bin/webpacker-dev-server || pnpm dev"
alias rs="./bin/rails s"
alias rc="./bin/rails c"
alias bj="RAILS_LOG_TO_STDOUT=1 ./bin/jobs"
alias rt="./bin/rspec"
alias rails-session="~/dotfiles/tmux/rails-session.sh"
alias mobile-session="~/dotfiles/tmux/mobile-session.sh"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"

eval "$(/opt/homebrew/bin/brew shellenv)"
eval "$(nodenv init -)"
eval "$(rbenv init -)"
eval "$(pyenv init -)"
eval "$(jenv init -)"
# export JAVA_HOME="$HOME/.jenv/versions/`jenv version-name`"
export JAVA_HOME=$(/usr/libexec/java_home)
export PATH=$JAVA_HOME/bin:$PATH

export ANDROID_HOME="$HOME/Library/Android/sdk/"
export PATH="$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools"

# export NODE_BUILD_DEFINITIONS=$(brew --prefix node-build-update-defs)/share/node-build
export PGGSSENCMODE="disable"
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
# Add Visual Studio Code (code)
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# postgres
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"

# wEaDo
function irb () {
  echo "require 'irb';require 'irb/completion';class String;def wEaDo;arr = [];change = false;self.split('').each do |char|;unless (char =~ /\w/).     nil?;arr << (change ? char.upcase : char.downcase);change = !change;else;arr << char;end;end;arr.join(' ');end;end;IRB.start;" > ~/wEaDo.rb
  ruby ~/wEaDo.rb
}

function adb-reverse-dev-ports() {
    local device=${1:-emulator-5554}
    adb -s "$device" reverse tcp:9001 tcp:9001 &&
    adb -s "$device" reverse tcp:9000 tcp:9000 &&
    adb -s "$device" reverse tcp:3000 tcp:3000
}

# Records the screen until Ctrl+C (or screenrecord's 3-minute cap), pulls the video, then deletes it from the device.
function adb-record() {
    local destination=${1:?usage: adb-record <destination.mp4> [device]}
    local device=${2:-emulator-5554}
    local remote=/sdcard/adb-record.mp4
    (
        trap 'true' INT
        adb -s "$device" shell screenrecord "$remote"
        sleep 2
        adb -s "$device" pull "$remote" "$destination" && adb -s "$device" shell rm "$remote"
    )
}

# Saves a full-resolution screenshot of the device; removes the file if the capture fails.
function adb-shot() {
    local destination=${1:?usage: adb-shot <destination.png> [device]}
    local device=${2:-emulator-5554}
    adb -s "$device" exec-out screencap -p > "$destination" || { rm -f "$destination"; return 1; }
}
alias vim=nvim

# Not `op run`: it stays between the shell and claude and swallows Ctrl-Z, hanging the terminal.
claude() {
  local -a args
  local private_settings="$HOME/dotfiles/private/claude/settings.json"
  [[ -f $private_settings ]] && args=(--settings "$private_settings")
  if (( ! $+commands[op] )); then
    command claude "${args[@]}" "$@"
    return
  fi
  local env_lines
  env_lines=$(op inject --in-file="$HOME/dotfiles/claude/op.env") || return
  (
    export "${(@M)${(@f)env_lines}:#[A-Za-z_]*=*}"
    exec command claude "${args[@]}" "$@"
  )
}

[[ ":$PATH:" == *":$HOME/.local/bin:"* ]] || export PATH="$HOME/.local/bin:$PATH"
export PATH=$PATH:$HOME/.maestro/bin

if [[ -f ~/dotfiles/private/zshrc ]]; then
  source ~/dotfiles/private/zshrc
fi

# opencode
export PATH=$HOME/.opencode/bin:$PATH

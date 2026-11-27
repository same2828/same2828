# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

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
zstyle ':omz:update' mode auto      # update automatically without asking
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
# HIST_STAMPS="%d/%m/%Y %T"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Silence launching ssh-agent
zstyle :omz:plugins:ssh-agent quiet yes
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' fzf-flags '--height=99%'
zstyle ':fzf-tab:*' continuous-trigger ''
# zstyle ':fzf-tab:*' accept-line ''

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git ssh-agent fzf-tab zsh-autosuggestions fast-syntax-highlighting fzf)
# plugins=(git ssh-agent fzf-tab zsh-autosuggestions zsh-syntax-highlighting fzf)
# plugins=(git ssh-agent fzf-tab sudo dirhistory zsh-autosuggestions zsh-syntax-highlighting fzf)

# zsh-completions
# fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src

source $ZSH/oh-my-zsh.sh
source <(fzf --zsh)

#-------------------------------------------------------------------------------
# User configuration
#-------------------------------------------------------------------------------
setopt HIST_EXPIRE_DUPS_FIRST  # When trimming history, remove duplicates before older unique entries
setopt HIST_FIND_NO_DUPS       # Skip duplicate entries when searching history (prevents repeated results)
setopt HIST_IGNORE_ALL_DUPS    # Keep only the most recent occurrence of a command in history
setopt HIST_IGNORE_DUPS        # Ignore consecutive duplicate commands (e.g., "ls" followed by "ls")
setopt HIST_IGNORE_SPACE       # Exclude commands prefixed with a space from history (useful for secrets)
setopt HIST_SAVE_NO_DUPS       # Prevent duplicate entries from being written to the history file
setopt SHARE_HISTORY           # Share history between sessions

# export EDITOR="command codium --wait"
export EDITOR="command code --wait"
export VISUAL="$EDITOR"
export LS_COLORS="$LS_COLORS:ow=1;34:tw=1;34:di=1;36" # Prevent highlighting of directories (green background)
export TZ="Australia/Sydney"
export HISTFILE="$HOME/.zsh_history"  # Explicitly set history file location
export HISTSIZE=1000                  # Maximum lines kept in memory (https://old.reddit.com/r/zsh/comments/x7uj9e/measuring_the_best_value_of_histsize)
export SAVEHIST=1000                  # Maximum lines saved to $HISTFILE

# Exports
# -------
export ANTHROPIC_MODEL='claude-opus-5-5[1m]'

# OhMyZSH Override
git_main_branch() {
  echo master
}
# zsh-autosuggestions
#--------------------
# ctrl + j = toggle zsh-autosuggestions on/off
bindkey '^j' autosuggest-toggle
# bindkey '^k' toggle-fzf-tab
# Enforce < 81 character limit
ZSH_AUTOSUGGEST_HISTORY_IGNORE="(?(#c81,)|*\|*|*gcmsg '*|*gcmsg \"*|*gc!*|*gcmsg!*|(brew (info|install|uninstall|upgrade|tap)|cd|git (add|branch|checkout|clone|merge|rebase|remote)|ga(| *)|gbd*|gc|gca|gcam|gcas|gcasm|gcb|gcl|gcmsg|gco|gcs|gcsm|git commit -(am|m)|mkdir|mkcd|npm (install|uninstall|link|unlink)|npx|pnpm (add|remove|install|uninstall|link|unlink|up|update|upgrade)|yarn (add|remove|link|unlink|up)|youtube-dl) *|gcmsg (fix*|temp|test|wip))"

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
# alias zshconfig='mate ~/.zshrc'
# alias ohmyzsh='mate ~/.oh-my-zsh'

perl-grep() {
  if [ $# -eq 0 ] || [ $# -gt 2 ]; then
    echo "Usage: prep 'regex-pattern' [filename]"
    return 1
  fi
  local pattern="$1"
  if [ $# -eq 1 ]; then
    # perl -nle "print if /$pattern/gim"
    perl -nle "if (/$pattern/gim) { s/($pattern)/\033[1;31m\$1\033[0m/gim; print }"
  elif [ $# -eq 2 ]; then
    local filename="$2"
    # perl -nle "print if /$pattern/gim" $filename
    perl -nle "if (/$pattern/gim) { s/($pattern)/\033[1;31m\$1\033[0m/gim; print }" $filename
  fi
}
alias prep='perl-grep'
# perl-grep-only-matching() {
#   if [ $# -eq 0 ] || [ $# -gt 2 ]; then
#     echo "Usage: pgrep2 'regex-pattern' [filename]"
#     return 1
#   fi
#   local pattern="$1"
#   if [ $# -eq 1 ]; then
#     perl -nle "print \"\033[1;31m\$&\033[0m\" while /$pattern/gim"
#   elif [ $# -eq 2 ]; then
#     local filename="$2"
#     perl -nle "print \"\033[1;31m\$&\033[0m\" while /$pattern/gim" $filename
#   fi
# }
# alias prep2='perl-grep-only-matching'

# Coreutils
#----------
# export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"

# CSE SSH
#--------
# eval "$(ssh-agent -s)" &> /dev/null
# ssh-add ~/.ssh/gitlab-cse &> /dev/null

# Homebrew
#---------
# eval $(/home/linuxbrew/.linuxbrew/bin/brew shellenv)
# export BREW_HOME="/home/linuxbrew/.linuxbrew/bin"
# export PATH="/home/linuxbrew/.linuxbrew/bin:$PATH"
# export PATH="/usr/local/bin:$PATH"  # macOS Intel (could also be /usr/local/sbin)
export PATH="/opt/homebrew/bin:$PATH" # macOS M1

# Starship
#---------
eval "$(starship init zsh)"

# FZF
#----
# alias f='fzf'
# export FZF_BASE="/opt/homebrew/bin/fzf"
# Non FD
# export FZF_CTRL_T_OPTS="--walker-skip .git,node_modules,target"
# export FZF_CTRL_R_OPTS="--walker-skip .git,node_modules,target"
# export FZF_ALT_C_OPTS="--walker-skip .git,node_modules,target --preview 'tree -C {}'"
# Using FD
# export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude={'**/.DS_Store/**','**/.dump*/**','**/.git/**','**/.idea/**','**/.npm*/**','**/.nvm/**','**/.pnpm*/**','**/.temp*/**','**/.tmp*/**','**/.vol/**','**/.vscode*/**','**/.yarn*/**','**/Applications/**','**/bin/**','**/build/**','**/cores/**','**/dist/**','**/downloads/**','**/eggs/**','**/etc/**','**/history/**','**/lib/**','**/lib64/**','**/Library/**','**/mnt/**','**/node_modules/**','**/opt/**','**/parts/**','**/private/**','**/sbin/**','**/sdist/**','**/System/**','**/target/**','**/temp/**','**/tmp/**','**/usr/**','**/var/**','**/venv/**','**/Volumes/**','**/wheels/**'}"
FD_OPTIONS="--strip-cwd-prefix --follow --exclude={'**/.*OneDrive*','**/.android','**/.aws','**/.azure','**/.backup*','**/.bin*','**/.boto','**/.brew','**/.build','**/.bundle','**/.cache*','**/.cfg','**/.CFUserTextEncoding*','**/.classpath','**/.codeium','**/.conf','**/.config','**/.cups','**/.dbus','**/.dist*','**/.docker','**/.dotnet','**/.DS_Store','**/.dump*','**/.editorconfig','**/.eggs','**/.env','**/.factorypath','**/.firebase','**/.font*','**/.git','**/.gitflow*','**/.gradle','**/.hg*','**/.history','**/.homebrew','**/.hushlogin','**/.icloud','**/.idea*','**/.kube/cache','**/.landscape','**/.lemminx','**/.lesshst','**/.linuxbrew','**/.local','**/.localized','**/.m2','**/.matplotlib','**/.mounty','**/.next','**/.node_modules*','**/.node*','**/.nox','**/.npm*','**/.nvm*','**/.oh-my-zsh','**/.out','**/.output','**/.pnpm*','**/.postman','**/.project','**/.python*','**/.settings','**/.sf','**/.sts*','**/.svn','**/.target','**/.temp*','**/.temporary*','**/.temurin*','**/.tldrc','**/.tmp*','**/.tox','**/.trash*','**/.Trash*','**/.venv','**/.vercel','**/.vnc','**/.vol','**/.vscode*','**/.webpack*','**/.yarn*','**/.zcompdump*','**/.zprofile?*','**/.zsh_sessions*','**/.zshrc?*','**/*OneDrive*','**/3D Objects','**/AppData','**/Application*','**/backup*','**/Backup*','**/bin','**/boot','**/build.*','**/build*','**/Build*','**/cache*','**/Cache*','**/certs','**/Certs','**/Chrome Download','**/Chrome*','**/Contacts','**/cores','**/cvmfs','**/CVS','**/Default','**/Desktop','**/dist','**/Documents','**/Drop*Box','**/dump*','**/eggs','**/env','**/etc','**/External*','**/favorite*','**/Favorite*','**/favourite*','**/Favourite*','**/font*','**/Font*','**/Game*','**/history*','**/History*','**/home/(!s3same)','**/home/(!s3same)','**/home/(!s3samedev)','**/home/(!same)','**/htmlcov','**/Idm','**/IDM','**/image*','**/Image*','**/img*','**/InstallArea','**/Intel','**/Lecture*','**/lib','**/Lib','**/lib64','**/Libraries','**/Library*','**/Link*','**/media','**/Media','**/mnt','**/Movies','**/Mp3tag','**/Music','**/node_modules*','**/NVIDIA*','**/opt','**/out','**/output','**/People','**/PerfLogs','**/Personal','**/photo*','**/Photo*','**/pic*','**/Pic*','**/picture*','**/Picture*','**/Postman','**/prebundle','**/private','**/proc','**/Program Files (x86)','**/Program Files','**/ProgramData','**/Public','**/root','**/Root','**/run','**/Saved Games','**/sbin','**/Screenshot*','**/sdist','**/Search*','**/Shared*','**/Sharing*','**/srv','**/Standard Notes*','**/standardnotes*','**/Steam','**/sys','**/System*','**/target.*','**/target*','**/Target*','**/temp*','**/Temp*','**/Thumbs.db','**/tmp*','**/Tmp*','**/Tool*','**/torrent*','**/Torrent*','**/usr','**/Utilities','**/Utility','**/var','**/venv','**/vid*','**/Vid*','**/video*','**/Video*','**/vod*','**/Vod*','**/volumes','**/Volumes','**/vscode*','**/wheels','**/Windows'}"
export FZF_DEFAULT_COMMAND="fd --type f --type l --hidden $FD_OPTIONS"
export FZF_CTRL_T_COMMAND="fd --hidden $FD_OPTIONS"
export FZF_ALT_C_COMMAND="fd --type d $FD_OPTIONS"
# 82 = green    #5FFF00, #00FF00
# 141 = purple  #AF87FF
# 212 = pink    #FF87D7, #FF00FF
# 215 = orange  #FFAF5F, #FFAF00
# 255 = gray
# blue = #8BE9FD, #69DFFE, #46D4FE
# red = #FF0000, #FF2B2B #FF5555
# fg = non-current line text
# hl = non-current line matched chars
# fg+ = current line text
# hl+ = current line matched chars
# --color fg+:#AF87FF,bg+:#000000,hl+:#FF2B2B # Use this for currLine text color to be purple and matched chars to be red
export FZF_DEFAULT_OPTS='
  --border
  --height=50%
  --layout=reverse
  --color fg:#FFFFFF,bg:#000000,hl:#69DFFE
  --color fg+:#FF2B2B,bg+:#000000,hl+:#FF2B2B
  --color info:#AF87FF,prompt:#FF2B2B,spinner:#FF2B2B,pointer:#FF2B2B,marker:#FF2B2B
'

# VSCode
#-------
# export PATH=$PATH:"/mnt/c/Users/same/AppData/Local/Programs/Microsoft VS Code/bin"
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# VSCodium > VSCode
#------------------
# alias code='codium'
# alias vscode='code'
# alias vcode='code'

# FNM
#----
# export PATH="$HOME/.fnm:$PATH" # Only needed if fnm installed via CLI and NOT with Homebrew
eval "$(fnm env --use-on-cd --shell zsh)"
function fnm() {
  # Extends fnm with the subcommand "upgrade"
  # https://github.com/Schniz/fnm/issues/781#issuecomment-2482846772
  # if [[ "$1" =~ ^(upgrade|update)$ ]]; then
  if [[ $1 == "upgrade" || $1 == "update" ]]; then
    # Validate that $2 exists and is a valid version number
    if [[ -z "$2" ]]; then
      echo "Usage: fnm update <node-version>"
      return 1
    elif ! [[ "$2" =~ ^[0-9]{2}$ ]]; then
      echo "Error: Invalid version number '$2'. Version number needs to be 2 digits"
      return 1
    fi
    local major_node_version="$2"
    local latest_remote_node_version=$(command fnm ls-remote | grep "$major_node_version" | tail -n 1 | awk '{print $1}')
    local current_node_version=$(node -v)
    if [[ "$current_node_version" == "$latest_remote_node_version" ]]; then
      echo -e "\033[1;32mAlready using the latest Node.js $2.x version: $current_node_version\033[0m"
      return 0
    fi
    local matched_versions=()
    local pattern_match_version="* v$2"
    local pattern_match_system="* system $2"
    local is_system=0
    local line=""
    command fnm ls | while read LINE; do
      line=${LINE}
      if (( $line[(I)$pattern_match_version] )); then
        matched_versions+=${${${line#* v}%% *}%% default}
      fi
      if (( $line[(I)$pattern_match_system] )); then
        is_system=1
      fi
    done
    for version in $matched_versions; do
      command fnm uninstall $version
    done
    command fnm install "$2"
    command fnm default "$2"
    command fnm use "$2"
    if (( $is_system )); then
      echo "Re-alias system default version"
      command fnm alias system $2
    fi
  else
    command fnm "$@"
  fi
}

# NVM
#----
# source /opt/local/share/nvm/init-nvm.sh # macOS Intel
# export NVM_DIR="$HOME/.nvm"
# [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
# [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# NodeJS
#-------
# export PATH="$PATH:/home/linuxbrew/.linuxbrew/opt/node@22/bin"
# export PATH="$PATH:/usr/local/opt/node@22/bin"
# export PATH="$PATH:/opt/homebrew/opt/node@22/bin"

# Docker
#-------
# Docker container management
alias d='docker'
alias dps='docker ps'
alias dpsa='docker ps -a'
# alias dstop='docker stop -t0'
alias d-start='docker start'
alias d-restart='docker restart -t0'
# alias drm='docker rm -f'
alias d-exec='docker exec -it'
# alias dlogs='docker logs -f'
alias d-inspect='docker inspect'
# Stop all running containers
d-stop-all-ctnrs() {
  docker ps -aq | xargs -r docker stop --signal=9 -t0
}
d-rm-all-ctnrs() {
  # docker rm -f $(docker ps -aq)
  docker ps -aq | xargs -r docker rm -f
}
alias dclean='d-rm-all-ctnrs'
d-stop-rm-all-ctnrs() {
  docker ps -aq | xargs -r docker stop --signal=9 -t0
  docker ps -aq | xargs -r docker rm -f
}
# Remove all dangling (unused) images
d-rmi-dangling() {
  docker images -qf dangling=true | xargs -r docker rmi -f
}
# Remove all dangling (unused) volumes
d-rmv-dangling() {
  docker volume ls -qf dangling=true | xargs -r docker volume rm -f
}
d-sh() {
  if [ $# -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: dsh <container-name-or-id>"
    return 1
  fi
  # docker exec -it "$1" "/usr/bin/env bash"
  docker ps -a | grep -iP "$1" | head -n 1 | awk '{print $1}' | xargs docker exec -it "$1" "/usr/bin/env bash"
}
# Follow logs of a container
d-logs() {
  if [ $# -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: dlogs <regex-pattern-of-cntr>"
    return 1
  fi
  # docker logs -f "$1"
  docker ps -a | grep -iP "$1" | head -n 1 | awk '{print $1}' | xargs docker logs -f
}
alias dlo='dlogs'
# Function to stop containers matching a name pattern
d-stop-grep() {
  if [ $# -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: docker-stop-grep <regex-pattern-of-cntr>"
    return 1
  fi
  docker ps -a | grep -iP "$1" | awk '{print $1}' | xargs -r docker stop --signal=9 -t0
}
alias d-stop='d-stop-grep'
# Function to remove containers matching a name pattern
d-rm-grep() {
  if [ $# -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: docker-rm-grep <regex-pattern-of-cntr>"
    return 1
  fi
  docker ps -a | grep -iP "$1" | awk '{print $1}' | xargs -r docker rm -f
}
alias d-rm='docker-rm-grep'
# Get container IP address
d-ip() {
  if [ $# -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: dip <regex-pattern-of-cntr>"
    return 1
  fi
  # docker inspect --format '{{ .NetworkSettings.IPAddress }}' "$1"
  docker ps -a | grep -iP "$1" |  head -n 1 | awk '{print $1}' | xargs docker inspect --format '{{ .NetworkSettings.IPAddress }}'
}
# Docker Images
# alias d-rmi='docker rmi -f'
alias d-images='docker images'
alias d-pull='docker pull'
alias d-build='docker build'
alias d-tag='docker tag'
# Function to remove images matching a name pattern
docker-rmi-grep() {
  if [ $# -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: docker-rmi-grep <regex-pattern-of-image>"
    return 1
  fi
  docker images | grep -iP "$1" | awk '{print $1}' | xargs -r docker rmi -f
}
alias d-rmi='docker-rmi-grep'
# Docker Volumes and Networks
alias d-vls='docker volume ls'
alias d-vrm='docker volume rm -f'
alias d-nls='docker network ls'
alias d-nrm='docker network rm -f'
# Docker Ccleanup
alias d-prune='docker system prune -f'
alias d-prune!='docker system prune -af --volumes'
# Docker Compose
alias dc='docker compose'
alias dc-build='docker compose build'
alias dc-down='docker compose down -t0'
alias dc-exec='docker compose exec'
alias dc-logs='docker compose logs'
alias dc-ps='docker compose ps'
alias dc-pull='docker compose pull'
alias dc-restart='docker compose restart -t0'
alias dc-start='docker compose start'
alias dc-stop='docker compose stop -t0'
alias dc-up='docker compose up'
alias dc-upd='docker compose up -d'
docker-compose-logs-follow() {
  if [ -z "$1" ]; then
    docker compose logs -f
  else
    docker compose logs -f "$1"
  fi
}
alias dclo='docker-compose-logs-follow'
# Tear down a WHOLE docker compose project by name: kill = SIGKILL (the compose equivalent of docker stop --signal=9 -t0),
# then down removes its containers AND networks (named volumes are kept). Works from ANY directory, compose finds the project by its labels
_d-compose-teardown() {
  local proj=$1 output
  docker compose -p "$proj" kill >/dev/null 2>&1
  if ! output=$(docker compose -p "$proj" down -t0 2>&1); then
    echo -e "\033[1;31mERROR: Failed to tear down compose project $proj\033[0m"
    echo "$output"
    return 1
  fi
}
# Interactively pick docker containers and/or WHOLE docker compose projects to stop and remove
# - containers:       docker stop --signal=9 -t0 + docker rm -f
# - compose projects: docker compose -p <project> kill + docker compose -p <project> down -t0 (see _d-compose-teardown)
# Removing the LAST container of a compose project one by one also removes the network(s) it leaves behind
# (usage: d-stop-rm [fzf-query] -> e.g. d-stop-rm postgres pre-fills the search, then CTRL-A selects every match)
d-stop-rm() {
  if [ $# -gt 1 ]; then
    echo -e "Usage: \033[1;32md-stop-rm [fzf-query]\033[0m"
    return 1
  fi
  local psOutput
  # '|' delimited (NOT tabs): zsh's read collapses consecutive tabs, which would shift the columns after an EMPTY compose label
  if ! psOutput=$(docker ps -a --format '{{.ID}}|{{.Names}}|{{.Image}}|{{.State}}|{{.Status}}|{{.Label "com.docker.compose.project"}}|{{.Label "com.docker.compose.service"}}' 2>&1); then
    echo -e "\033[1;31mERROR: docker ps failed (is Docker running?)\033[0m"
    echo "$psOutput"
    return 1
  fi
  if [[ -z "$psOutput" ]]; then
    echo -e "\033[1;32mNO docker containers to stop or remove\033[0m"
    return 0
  fi
  local id name image state statusText project service compose line key proj
  local -A nameOf projectOf projectTotal projectRunning
  local -a containerRows projectRows selected selContainers selProjects keptContainers affectedProjects
  while IFS='|' read -r id name image state statusText project service; do
    nameOf[$id]=$name
    projectOf[$id]=$project
    compose=-
    if [[ -n "$project" ]]; then
      compose="$project/$service"
      projectTotal[$project]=$(( ${projectTotal[$project]:-0} + 1 ))
      [[ "$state" == running ]] && projectRunning[$project]=$(( ${projectRunning[$project]:-0} + 1 ))
    fi
    containerRows+=("c:$id|$name|$statusText|$image|$compose")
  done <<< "$psOutput"
  for proj in ${(ko)projectTotal}; do
    projectRows+=("p:$proj|[compose] $proj|${projectRunning[$proj]:-0}/${projectTotal[$proj]} running|WHOLE project (containers + networks)|$proj")
  done
  # Each row starts with a hidden key (c:<container-id> or p:<compose-project>): --with-nth hides it, but fzf still prints it back
  local -a fzfOpts=(-m --header-lines=1 --with-nth=2.. --query="$1" --prompt='Stop + remove> '
    --header='TAB = select, CTRL-A = select all matches, a [compose] row = the WHOLE project'
    --bind 'ctrl-a:select-all' --preview-window=down,50%
    --preview 'k={1}; case $k in p:*) docker ps -a --filter "label=com.docker.compose.project=${k#p:}" --format "table {{.Names}}\t{{.State}}\t{{.Status}}\t{{.Image}}" ;; *) docker logs --tail 50 "${k#c:}" 2>&1 ;; esac')
  selected=(${(f)"$(print -rl -- 'KEY|NAME|STATUS|IMAGE|COMPOSE' "${projectRows[@]}" "${containerRows[@]}" | column -t -s '|' | fzf "${fzfOpts[@]}")"})
  if (( ${#selected} == 0 )); then
    echo -e "Stop + remove CANCELLED"
    return 1
  fi
  for line in "${selected[@]}"; do
    key=${line%% *}
    case "$key" in
      p:*) selProjects+=("${key#p:}") ;;
      c:*) selContainers+=("${key#c:}") ;;
    esac
  done
  # Skip containers whose WHOLE compose project was also selected, the project teardown already covers them
  for id in "${selContainers[@]}"; do
    (( ${selProjects[(Ie)${projectOf[$id]}]} )) || keptContainers+=("$id")
  done
  selContainers=("${keptContainers[@]}")
  echo -e "About to \033[1;31mSTOP (SIGKILL) and REMOVE\033[0m:"
  for proj in "${selProjects[@]}"; do
    echo -e "  compose project \033[1;36m$proj\033[0m (${projectTotal[$proj]} containers + its networks)"
  done
  for id in "${selContainers[@]}"; do
    echo -e "  container       \033[1;35m${nameOf[$id]}\033[0m ($id)"
  done
  if ! prompt-yes-no "Proceed?"; then
    echo -e "Stop + remove CANCELLED"
    return 1
  fi
  for proj in "${selProjects[@]}"; do
    _d-compose-teardown "$proj" && echo -e "\033[1;31mRemoved\033[0m compose project \033[1;36m$proj\033[0m"
  done
  if (( ${#selContainers} )); then
    docker stop --signal=9 -t0 "${selContainers[@]}" >/dev/null
    for id in "${selContainers[@]}"; do
      if docker rm -f "$id" >/dev/null; then
        echo -e "\033[1;31mRemoved\033[0m container \033[1;35m${nameOf[$id]}\033[0m"
        [[ -n "${projectOf[$id]}" ]] && affectedProjects+=("${projectOf[$id]}")
      fi
    done
  fi
  # docker rm -f does NOT remove compose networks, so once a project's LAST container is gone, tear down what it left behind
  for proj in "${(u)affectedProjects[@]}"; do
    if [[ -z "$(docker ps -aq --filter "label=com.docker.compose.project=$proj")" && -n "$(docker network ls -q --filter "label=com.docker.compose.project=$proj")" ]]; then
      _d-compose-teardown "$proj" && echo -e "\033[1;31mRemoved\033[0m leftover network(s) of compose project \033[1;36m$proj\033[0m"
    fi
  done
}

# Kubernetes
#-----------
alias k='kubectl'
alias kcx='kubectx'
alias kctx='kubectx'
alias kns='kubens'
k-info() {
  local context=$(kubectl config current-context 2>/dev/null)
  # context=${context:-no-context-set}
  if [[ -z "$context" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes CONTEXT is set, set using kcx\033[0m"
    return 1
  fi
  echo -e "Context: \033[1;35m$context\033[0m"
  # local namespace=$(kubectl config view --minify | grep namespace | cut -d" " -f6)
  local namespace=$(kubectl config view --minify -o 'jsonpath={..namespace}' 2>/dev/null)
  # namespace=${namespace:-no-namespace-set}
  if [[ -z "$namespace" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes NAMESPACE is set, set using kns\033[0m"
    return 1
  fi
  echo -e "Namespace: \033[1;35m$namespace\033[0m"
}
alias kinfo='k-info'
k-get-pods() {
  local context=$(kubectl config current-context 2>/dev/null)
  # context=${context:-no-context-set}
  if [[ -z "$context" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes CONTEXT is set, set using kcx\033[0m"
    return 1
  fi
  echo -e "Context: \033[1;35m$context\033[0m"
  # local namespace=$(kubectl config view --minify | grep namespace | cut -d" " -f6)
  local namespace=$(kubectl config view --minify -o 'jsonpath={..namespace}' 2>/dev/null)
  # namespace=${namespace:-no-namespace-set}
  if [[ -z "$namespace" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes NAMESPACE is set, set using kns\033[0m"
    return 1
  fi
  echo -e "Namespace: \033[1;35m$namespace\033[0m"
  kubectl get pods -n $namespace
}
alias kpo='k-get-pods'
k-get-pods-grep() {
  if [ $# -ne 1 ]; then
    echo "Usage: kpog <pod-name-to-grep>"
    return 1
  fi
  local context=$(kubectl config current-context 2>/dev/null)
  # context=${context:-no-context-set}
  if [[ -z "$context" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes CONTEXT is set, set using kcx\033[0m"
    return 1
  fi
  echo -e "Context: \033[1;35m$context\033[0m"
  # local namespace=$(kubectl config view --minify | grep namespace | cut -d" " -f6)
  local namespace=$(kubectl config view --minify -o 'jsonpath={..namespace}' 2>/dev/null)
  # namespace=${namespace:-no-namespace-set}
  if [[ -z "$namespace" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes NAMESPACE is set, set using kns\033[0m"
    return 1
  fi
  echo -e "Namespace: \033[1;35m$namespace\033[0m"
  kubectl get pods -n $namespace | perl-grep "$1"
}
alias kpog='k-get-pods-grep'
k-get-pods-watch() {
  local context=$(kubectl config current-context 2>/dev/null)
  # context=${context:-no-context-set}
  if [[ -z "$context" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes CONTEXT is set, set using kcx\033[0m"
    return 1
  fi
  echo -e "Context: \033[1;35m$context\033[0m"
  # local namespace=$(kubectl config view --minify | grep namespace | cut -d" " -f6)
  local namespace=$(kubectl config view --minify -o 'jsonpath={..namespace}' 2>/dev/null)
  # namespace=${namespace:-no-namespace-set}
  if [[ -z "$namespace" ]]; then
    echo -e "\033[1;31m ERROR: No Kubernetes NAMESPACE is set, set using kns\033[0m"
    return 1
  fi
  echo -e "Namespace: \033[1;35m$namespace\033[0m"
  kubectl get pods -n "$(kubectl config view --minify | grep namespace | cut -d" " -f6)" --watch
}
alias kpow='k-get-pods-watch'
k-describe-pod() {
  if [ $# -ne 1 ]; then
    echo "Usage: kdpo <pod-name-to-describe>"
    return 1
  fi
  kubectl describe pod "$1"
}
alias kdo='k-describe-pod'
alias kdp='k-describe-pod'
k-follow-pod-logs() {
  if [ $# -ne 1 ]; then
    echo "Usage: klo <pod-name-to-view-logs>"
    return 1
  fi
  kubectl logs -f "$1"
}
alias klo='k-follow-pod-logs'
# kx() {
#   [ "$1" ] && kubectl config use-context "$1" || kubectl config current-context
# }
# kn() {
#   [ "$1" ] && kubectl config set-context --current --namespace "$1" || kubectl config view --minify | grep --color=always namespace | cut -d" " -f6
# }
# kx() {
#   if [ -n "$1" ]; then
#     kubectl config use-context "$1"
#   else
#     kubectl config current-context
#   fi
# }
# kn() {
#   if [ -n "$1" ]; then
#     kubectl config set-context --current --namespace "$1"
#   else
#     kubectl config view --minify | grep --color=always namespace | cut -d' ' -f6
#   fi
# }

# C++
#----
g++-compile-and-run() {
  if [ "$#" -eq 0 ]; then
    echo "Usage: g-- <source-file>"
    return 1
  fi
  local srcFile="$1"
  # Append '.cpp' if not present
  if [[ "$srcFile" != *.cpp ]]; then
    srcFile="${srcFile}.cpp"
  fi
  local outputFile="${srcFile%.*}"
  g++-16 "$srcFile" -o "$outputFile"
  echo -e "Compiled \033[1;32m$srcFile\033[0m to \033[1;32m$outputFile\033[0m"
  echo -e "Running \033[1;32m./$outputFile\033[0m"
  ./"$outputFile"
}
alias c++='g++-compile-and-run'
alias cpp='g++-compile-and-run'
alias g--='g++-compile-and-run'
alias gpp='g++-compile-and-run'

# Java / JDK configuration
#-------------------------
# export JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk-25-eclipse-temurin.jdk/Contents/Home # macos Intel
# export PATH="$JAVA_HOME/bin:$PATH" # macos Intel
# Save the PATH that existed before adding Java.
export PATH_BASE="$PATH"
use-jdk() { # >/dev/null 2>&1 # &>/dev/null (shortcut for both stdout and stderr)
  local quiet=false
  if [[ "$1" == "--quiet" ]]; then
    quiet=true
    shift
  fi
  local version="$1"
  local java_home
  java_home=$(/usr/libexec/java_home -v "$version" 2>/dev/null)
  if [[ -z "$java_home" ]]; then
    echo "ERROR: Java JDK $version is not installed." >&2
    return 1
  fi
  export JAVA_HOME="$java_home"
  export PATH="$JAVA_HOME/bin:$PATH_BASE"
  if [[ "$quiet" == false ]]; then
    echo "Switched to Java JDK: $version"
    echo "JAVA_HOME: $JAVA_HOME"
    java -version
  fi
}
alias j17='use-jdk 17'
alias j21='use-jdk 21'
alias j25='use-jdk 25'
alias j='java'
alias jdk-list='/usr/libexec/java_home -V'
# Default JDK
use-jdk --quiet 25
# Interactive JDK switcher
jdk-change() {
  echo "------------------------------------------------------------"
  echo "Available Java JDK versions on this system:"
  echo "------------------------------------------------------------"
  /usr/libexec/java_home -V
  echo "------------------------------------------------------------"
  echo -n "Enter Java JDK version to use: "
  read -r response
  echo "------------------------------------------------------------"
  if [[ ! "$response" =~ ^[[:digit:]]{1,2}$ ]]; then
    echo -e "\033[1;31mERROR: Enter a valid Java JDK version number\033[0m"
    return 1
  fi
  use-jdk "$response"
}
java-compile() {
  if [ "$#" -eq 0 ]; then
    echo "Usage: jc <source-file>"
    return 1
  fi
  local srcFile="$1"
  # Append '.java' if not present
  if [[ "$srcFile" != *.java ]]; then
    srcFile="${srcFile}.java"
  fi
  # Split path into directory and base name (without extension)
  local dir="${srcFile:h}"          # head: dirname
  local base="${${srcFile:t}%.*}"   # tail: basename minus extension
  [[ "$dir" == "$srcFile" ]] && dir="."   # no directory component
  local outputFile="$dir/$base.class"
  javac "$srcFile" || return 1
  echo -e "Compiled \033[1;35m$srcFile\033[0m to \033[1;35m$outputFile\033[0m"
}
alias jc='java-compile'
alias j-compile='java-compile'
java-compile-run() {
  if [ "$#" -eq 0 ]; then
    echo "Usage: j++ <source-file>"
    return 1
  fi
  local srcFile="$1"
  # Append '.java' if not present
  if [[ "$srcFile" != *.java ]]; then
    srcFile="${srcFile}.java"
  fi
  # Split path into directory and base name (without extension)
  local dir="${srcFile:h}"          # head: dirname
  local base="${${srcFile:t}%.*}"   # tail: basename minus extension
  [[ "$dir" == "$srcFile" ]] && dir="."   # no directory component
  local outputFile="$dir/$base.class"
  javac "$srcFile" || return 1
  # echo -e "Compiled \033[1;35m$srcFile\033[0m to \033[1;35m$outputFile\033[0m"
  # echo -e "Running \033[1;35mjava -cp $dir $base\033[0m"
  # echo -e "--------------------------------------------------"
  java -cp "$dir" "$base"
}
alias j-run='java-compile-run'
alias j--='java-compile-run'
alias j++='java-compile-run'
alias jcr='java-compile-run'
java-info() {
  java -version
  echo "\$JAVA_HOME:" $JAVA_HOME
}
alias which-java='java-info'
java-clean() {
  find . -type f -name '*.class' -delete
  # rm -- ./*.class(N)
}
alias j-clean='java-clean'
alias jcl='java-clean'
# Maven
#------
mvnn() {
  local skip_test_compile=""
  local skip_test_run=""
  local response=""
  local RED='\033[1;31m'
  local GREEN='\033[1;32m'
  local RESET='\033[0m'
  echo -n -e "${RED}Skip Test COMPILATION? [y/N]: ${RESET}"
  read response
  if [[ "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    skip_test_compile="-Dmaven.test.skip=true"
  else
    echo -n -e "${RED}Skip Test EXECUTION? [y/N]: ${RESET}"
    read response
    if [[ "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
      skip_test_run="-DskipTests"
    fi
  fi
  # Construct and run the command
  # Use array for better argument handling in zsh
  local -a mvn_args
  mvn_args=(clean install -U)
  [[ -n "$skip_test_compile" ]] && mvn_args+=("$skip_test_compile")
  [[ -n "$skip_test_run" ]] && mvn_args+=("$skip_test_run")

  echo -e "${GREEN}Running: mvn ${mvn_args[*]}${RESET}"
  command mvn "${mvn_args[@]}"
}
alias mvn--='mvn clean install -DskipTests'
alias mvn++='mvn clean install -U -DskipTests' # Compiles test classes but skips test execution
alias mvn++!='mvn clean install -U -Dmaven.test.skip=true' # Skips test compilation and test execution
alias mvn-compile='mvn clean install -U -DskipTests'
alias mvn-install='mvn clean install -U'
alias mvn-dependency-tree='mvn dependency:tree -Dverbose'
alias mvn-tree='mvn dependency:tree -Dverbose'
alias mvn-pom='mvn help:effective-pom -Dverbose=true'
alias mvn-effective-pom='mvn help:effective-pom -Dverbose=true'
alias mvn-display-dependency-updates='mvn versions:display-dependency-updates'
alias mvn-display-property-updates='mvn versions:display-property-updates'
# alias mvn-run='mvn spring-boot:run -Dspring-boot.run.arguments=--debug -Dspring-boot.run.profiles=local'
mvn-run() {
  local profile="${1:-local}"
  mvn spring-boot:run -Dspring-boot.run.arguments=--debug -Dspring-boot.run.profiles="$profile"
}
# mvn-dependency-tree-print-to-file() {
#   if [ $# -eq 1 ]; then
#     local outputFile="$1"
#     mvn dependency:tree -Dverbose -DoutputFile=$outputFile
#     return 0
#   fi
#   mvn dependency:tree -Dverbose -DoutputFile=mvn-dependency-tree.txt
# }
# alias mvn-tree-cat='mvn-dependency-tree-print-to-file'
# mvn-dependency-tree-filter-for-groupId-artifactId() {
#   if [ $# -eq 0 ] || [ $# -gt 2 ]; then
#     echo "Usage: mvn-tree-filter <groupId> [artifactId] (if artifactId not provided, it will be assumed to be the same as groupId)"
#     return 1
#   fi
#   local groupId="$1"
#   local artifactId="$1"
#   if [ $# -eq 1 ]; then
#     mvn dependency:tree -Dverbose -Dincludes=$groupId:$artifactId
#   elif [ $# -eq 2 ]; then
#     artifactId="$2"
#     mvn dependency:tree -Dverbose -Dincludes=$groupId:$artifactId
#   fi
# }
# alias mvn-tree-filter='mvn-dependency-tree-filter'

# Python
#-------
export PATH="/opt/homebrew/opt/python@3.13/libexec/bin:$PATH"
alias python='python3.13'
alias py='python3.13'

# Custom Functions
# ----------------
# Find process ID of process using given port (usage: find-process-id-on-port 3000)
find-port() {
  if [ $# -ne 1 ]; then
    echo "Usage: fport <port-number-to-search>"
    return 1
  fi
  lsof -i :$1
}
alias fport='find-port'
# Kill process ID of process using given port (usage: kill-process-on-port 3000)
kill-port() {
  if [ $# -ne 1 ]; then
    echo "Usage: kport <port-number-to-free>"
    return 1
  fi
  if [ -z "$(lsof -t -i:$1)" ]; then
    echo -e "NO process is using port: \033[1;32m$1\033[0m"
    return 1
  fi
  kill -9 $(lsof -t -i:$1)
}
# alias kpo='kport' # Note: This CONFLICTS with kpo == k get po
alias kport='kill-port'
alias free-port='kill-port'
# Kill given process id PID (usage: kp 1234)
kill-pid() {
  if [ $# -ne 1 ]; then
    echo "Usage: kpid <pid-to-kill>"
    return 1
  fi
  kill -9 $1
}
alias kpid='kill-pid'
# Show All Processes Owned By User (usage: mine)
mine() {
  ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,command | sort -k 2 -r | awk '{ $5=substr($5,1,70); for(i=6;i<=NF;i++) $5=$5" "$i; $5=substr($5,1,70); NF=5; printf "%5s %4s %4s %7s %-70s\n", $1, $2, $3, $4, $5 }'
  # ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,command | sort -k 2 -r | awk '{ $5=substr($5,1,70); for(i=6;i<=NF;i++) $5=$5" "$i; $5=substr($5,1,70); NF=5; print }'
  # ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,time,bsdtime,command --sort=-%cpu # Note: --sort=-%cpu does NOT work on macOS
  # ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,time,etime,command | sort -k 2 -r # Note: bsdtime does NOT work on macOS
  # ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,time,etime,command | sort -k 2 -r | awk '{ $7=substr($7,1,70); for(i=8;i<=NF;i++) $7=$7" "$i; $7=substr($7,1,70); NF=7; print }'
  # ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,time,etime,command | sort -k 2 -r | awk '{ $7=substr($7,1,70); for(i=8;i<=NF;i++) $7=$7" "$i; $7=substr($7,1,70); NF=7; print $1 " | " $2 " | " $3 " | " $4 " | " $5 " | " $6 " | " $7 }'
}
# Show Top 15 CPU Hogs (usage: cpuhogs)
cpuhogs() {
  ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,command | sort -k 2 -r | head -15 | awk '{ $5=substr($5,1,70); for(i=6;i<=NF;i++) $5=$5" "$i; $5=substr($5,1,70); NF=5; printf "%5s %4s %4s %7s %-70s\n", $1, $2, $3, $4, $5 }'
}
# Show Top 15 Memory Hogs (usage: memhogs)
memhogs() {
  ps "$@" -u "${USER}" -o pid,%cpu,%mem,start,command | sort -k 3 -r | head -15 | awk '{ $5=substr($5,1,70); for(i=6;i<=NF;i++) $5=$5" "$i; $5=substr($5,1,70); NF=5; printf "%5s %4s %4s %7s %-70s\n", $1, $2, $3, $4, $5 }'
}
ps-aux-regex() {
  if [ $# -ne 1 ]; then
    echo "Usage: psx <process-name-to-find-using-regex>"
    return 1
  fi
  # ps ax -o user,pid,%cpu,%mem,start,command | perl-grep "$1"
  ps ax -o user,pid,%cpu,%mem,start,command | sort -k 3 -r | perl-grep "$1"
}
alias psaux='ps-aux-regex'
alias psx='ps-aux-regex'
alias find-pid='ps-aux-regex'
alias fpid='ps-aux-regex'
ps-aux-ignore-case() {
  if [ $# -ne 1 ]; then
    echo "Usage: psxi <process-name-to-find-ignore-case>"
    return 1
  fi
  # ps ax -o user,pid,%cpu,%mem,start,command | perl-grep "$1"
  ps ax -o user,pid,%cpu,%mem,start,command | sort -k 3 -r | perl-grep "$1"
}
alias psauxi='ps-aux-ignore-case'
alias psxi='ps-aux-ignore-case'
ppkill() {
  if [ $# -ne 1 ]; then
    echo "Usage: ppkill <process-name-to-kill>"
    return 1
  fi
  pkill -9 -f "$1"
}
# Create directory and cd into it (usage: mkcd dirName)
mkcd() {
  if [ $# -ne 1 ]; then
    echo "Usage: mkcd <directory-name-to-create>"
    return 1
  fi
  if [ -d "$1" ]; then
    echo -en "Delete EXISTING folder \033[1;31m$1\033[0m? [y/N]: "
    read -r response
    # if [[ ! "$response" =~ ^[yY]$ ]] && [[ ! "$response" =~ ^$ ]]; then
    # if [[ ! "$response" =~ ^[yY]$ ]] && [[ -n "$response" ]]; then
    if [[ ! "$response" =~ ^[yY]$ ]]; then
      echo -e "CANCELLED deleting \033[1;33m$1\033[0m (already exists)"
      return 1
    else
      echo -e "\033[1;31mrm -rf $1\033[0m && \033[1;36mmkdir -p $1\033[0m"
      rm -rf "$1"
    fi
  fi
  mkdir -p "$1"
  cd "$1"
  # mkdir -p "$@"
  # cd "$@"
}
# Open Project with IntelliJ (usage: idea .)
idea() {
  # open -a "IntelliJ IDEA CE" "$1"
  open -a "IntelliJ IDEA" "$1"
}
# Upgrade zsh plugins
zsh-upgrade-plugins() {
  omz update
  for dir in "$ZSH/custom/plugins"/*; do
    if [ -d "$dir/.git" ]; then
      pluginName=$(basename "$dir")
      echo -e "Updating: \033[1;36m$pluginName\033[0m"
      cd "$dir"
      git pull --rebase --autostash
      # cd - > /dev/null
    else
      echo -e "\033[1;33m$(basename "$dir")\033[0m is NOT a git repository, skipping"
    fi
  done
  cd
}
alias omz-update='zsh-upgrade-plugins'
mvv() {
  # Execute mv -v passing all arguments ("$@")
  # Pipe output to sed to perform regex replacement for coloring
  local RED=$'\033[1;31m'
  local GREEN=$'\033[1;32m'
  local RESET=$'\033[0m'
  local MAGENTA=$'\033[1;35m'
  # command mv -v "$@" | sed "s/'\([^']*\)'/'"${MAGENTA}"\1"${RESET}"'/g"
  mv -v "$@" | sed -E "s/'([^']*)'(.*)'([^']*)'/${RED}'\1'${RESET}\2${GREEN}'\3'${RESET}/"
  # mv -v "$@" | perl -pe "s/'([^']*)'(.*)'([^']*)'/${RED}'\1'${RESET}\2${GREEN}'\3'${RESET}/"
}
no-sleep() {
  # -d prevents display sleep
  # -i prevents idle system sleep
  # -m prevents disk idle
  # -s prevents system sleep while on AC power
  # -u declares user activity
  caffeinate -dimsu
}
alias keep-awake='no-sleep'
wipe() {
  if [ $# -ne 1 ]; then
    echo "Usage: wipe <file-to-wipe>"
    return 1
  fi
  local fileToWipe=$1
  if [ ! -f "$fileToWipe" ]; then
    echo -e "ERROR: File \033[1;31m$fileToWipe\033[0m does not exist"
    return 1
  fi
  echo -en "Confirm WIPING of file \033[1;31m$fileToWipe\033[0m? [yes/N]: "
  read -r response
  if [[ ! "$response" =~ ^[yY]([eE][sS])?$ ]]; then
    echo -e "Wipe CANCELLED"
    return 1
  fi
  # cat /dev/null > "$fileToWipe"
  # : >| "$fileToWipe"
  truncate -s 0 "$fileToWipe"
  echo -e "Wiped file \033[1;31m$fileToWipe\033[0m"
}
jq-sort() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: jq-sort <json-file-to-sort-alphabetically>"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local tempFile="tmp-$(date +%s).json"
  jq -S '.' "$1" > "$tempFile" && command mv -v "$tempFile" "$1" || rm -f "$tempFile"
}
jq-array-sort() {
  if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: jq-array-sort [fields to 'sort_by' such as .foo or '.foo, .bar'] <json-array-file>"
    return 1
  fi
  # Grab the last argument as the file
  local file="${2:-$1}"
  if [[ ! -f "$file" ]]; then
    echo -e "ERROR: \033[1;31m$file\033[0m file not found"
    return 1
  fi
  local tempFile="tmp-$(date +%s).json"
  if [[ $# -eq 1 ]]; then
    jq 'sort' "$file" > "$tempFile" && command mv -v "$tempFile" "$file" || rm -f "$tempFile"
  else
    jq 'sort_by('"$1"')' "$file" > "$tempFile" && command mv -v "$tempFile" "$file" || rm -f "$tempFile"
  fi
}
jq-array-dedup() {
  if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: jq-array-dedup [field to 'unique_by' such as '.id' or 'length'] <json-array-file>"
    return 1
  fi

  local file="${2:-$1}"
  if [[ ! -f "$file" ]]; then
    echo -e "ERROR: \033[1;31m$file\033[0m file not found"
    return 1
  fi

  local tempFile="tmp-$(date +%s).json"
  if [[ $# -eq 1 ]]; then
    jq 'unique' "$file" > "$tempFile" && command mv -v "$tempFile" "$file" || rm -f "$tempFile"
  else
    jq 'unique_by('"$1"')' "$file" > "$tempFile" && command mv -v "$tempFile" "$file" || rm -f "$tempFile"
  fi
}
jq-convert-stringified-to-json() {
  if [ $# -lt 1 ]; then
    echo -e "Usage: \033[1;32mjq-convert-stringified-to-json <file> [key]\033[0m"
    echo -e "Omit \033[1;31m[key]\033[0m if \033[1;34m<file>\033[0m contains ONLY stringified JSON in quotes: \033[1;31m\"{\\\"key\\\": \\\"value\\\"}\"\033[0m"
    echo -e "Otherwise: \033[1;32mcat <file>\033[0m = \033[1;31m{ \"key-provided-as-\$1\": \"insert-stringified-json-here\" }\033[0m"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local tempFile="tmp-$(date +%s).json"
  if [ $# -eq 1 ]; then
    # cat "$1" | jq '. | fromjson' >"$tempFile"
    jq '. | fromjson' "$1" > "$tempFile" && command mv -v "$tempFile" "$1" || rm -f "$tempFile"
  else
    # cat "$1" | jq ".$2 | fromjson" >"$tempFile"
    jq --arg key "$2" '.[$key] | fromjson' "$1" > "$tempFile" && command mv -v "$tempFile" "$1" || rm -f "$tempFile"
  fi
}
yq-convert-json-to-yaml() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: yq-convert-json-to-yaml <json-file-to-convert-to-yaml>"
    return 1
  fi
  if [[ "$1" != *.json ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m is not a .json file"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local yamlFile="${1%.*}.yaml"
  yq -p json -Poy "$1" > "$yamlFile"
  echo -e "Converted $1 to \033[1;35m$yamlFile\033[0m"
}
yq-convert-xml-to-json() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: jq-sort <json-file-to-sort-alphabetically>"
    return 1
  fi
  if [[ "$1" != *.xml ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m is not an .xml file"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local tempYamlFile="tmp-$(date +%s).yaml"
  local jsonFile="${1%.*}.json"
  yq -Poy "$1" > "$tempYamlFile" && yq -oj -I2 "$tempYamlFile" > $jsonFile || { rm -f "$tempYamlFile"; return 1; }
  echo -e "Converted $1 to \033[1;35m$jsonFile\033[0m"
}
yq-convert-xml-to-yaml() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: yq-convert-xml-to-yaml <xml-file-to-convert-to-yaml>"
    return 1
  fi
  if [[ "$1" != *.xml ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m is not an .xml file"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local yamlFile="${1%.*}.yaml"
  yq -Poy "$1" > "$yamlFile"
  echo -e "Converted $1 to \033[1;35m$yamlFile\033[0m"
}
yq-convert-yaml-to-json() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: yq-convert-yaml-to-json <yaml-file-to-convert-to-json>"
    return 1
  fi
  if [[ "$1" != *.yaml && "$1" != *.yml ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m is not a .yaml or .yml file"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local tempYamlFile="tmp-$(date +%s).yaml"
  local jsonFile="${1%.*}.json"
  yq -p yaml -Poy "$1" > "$tempYamlFile" && yq -oj -I2 "$tempYamlFile" > "$jsonFile" || { rm -f "$tempYamlFile"; return 1; }
  rm -f "$tempYamlFile"
  echo -e "Converted $1 to \033[1;35m$jsonFile\033[0m"
}
yq-sort() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: yq-sort <yaml-file-to-sort-alphabetically>"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local tempFile="tmp-$(date +%s).yaml"
  yq 'sort_keys(..)' "$1" > "$tempFile" && command mv -v "$tempFile" "$1" || rm -f "$tempFile"
}
yq-strip-commas() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: yq-strip-commas <json-file-to-strip-of-trailing-commas>"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo -e "ERROR: \033[1;31m$1\033[0m file not found"
    return 1
  fi
  local -a flags=(-p=yaml -o=json)
  prompt-yes-no "Compact output (-I=0)?" && flags+=(-I=0)
  local tempFile="tmp-$(date +%s).json"
  yq "${flags[@]}" '.' "$1" >"$tempFile" && command mv -v "$tempFile" "$1" ||
    {
      rm -f "$tempFile"
      return 1
    }
}
timeis() {
  echo -e "----------"
  echo -e "YYYY-MM-DD"
  echo -e "----------"
  date +"%Y-%m-%d@%H:%M:%S"
  date +"%Y-%m-%d-%H:%M:%S"
  date +"%Y-%m-%d-%H-%M-%S"
  echo -e "----------"
  echo -e "DD-MM-YYYY"
  echo -e "----------"
  date +"%d-%m-%Y@%H:%M:%S"
  date +"%d-%m-%Y-%H:%M:%S"
  date +"%d-%m-%Y-%H-%M-%S"
  echo -e "--------------"
  echo -e "Unix Timestamp"
  echo -e "--------------"
  date +%s
}
timeis2() {
  echo -e "----------"
  echo -e "YYYY-MM-DD"
  echo -e "----------"
  date +"%Y-%m-%d@%I:%M:%S%p"
  date +"%Y-%m-%d-%I:%M:%S%p"
  date +"%Y-%m-%d-%I-%M-%S%p"
  echo -e "----------"
  echo -e "DD-MM-YYYY"
  echo -e "----------"
  date +"%d-%m-%Y@%I:%M:%S%p"
  date +"%d-%m-%Y-%I:%M:%S%p"
  date +"%d-%m-%Y-%I-%M-%S%p"
  echo -e "--------------"
  echo -e "Unix Timestamp"
  echo -e "--------------"
  date +%s
}
brew-outdated() {
  command brew update-reset > /dev/null 2>&1
  command brew update > /dev/null 2>&1
  command brew cleanup > /dev/null 2>&1
  echo "--------------------------------------------------"
  echo "Formulae"
  echo "--------------------------------------------------"
  command brew outdated --formula
  echo "--------------------------------------------------"
  echo "Casks"
  echo "--------------------------------------------------"
  # brew outdated --cask --greedy
  brew outdated --cask --greedy-auto-updates
}
alias brew-update='brew-outdated'
brew-reset() {
  command brew update-reset
}
# macOS Applications
#-------------------
force-quit-applications() {
  # Open "Force Quit Applications" window
  osascript -e 'tell application "System Events" to key code 53 using {command down, option down}'
}
alias fq='force-quit-applications'
chrome() {
  if osascript -e 'tell application "Google Chrome" to return (count of windows) > 0' 2>/dev/null | grep -q "true"; then
    # Chrome has windows open, just bring it to front
    open -a "Google Chrome"
  else
    # Chrome has no windows or is not running, open new incognito window
    open -n -a "Google Chrome" --args --incognito
  fi
}
# Open a new instance of Chrome (even if one is already running)
chrome-new-instance() {
  open -n -a "Google Chrome" --args --incognito
}
edge() {
  if osascript -e 'tell application "Microsoft Edge" to return (count of windows) > 0' 2>/dev/null | grep -q "true"; then
    # Edge has windows open, just bring it to front
    open -a "Microsoft Edge"
  else
    # Edge has no windows or is not running, open new incognito window
    open -n -a "Microsoft Edge" --args --inprivate
  fi
}
# Open a new instance of Edge (even if one is already running)
edge-new-instance() {
  open -n -a "Microsoft Edge" --args --inprivate
}
# Open Firefox
firefox() {
  open -a "Firefox"
}
alias ff='firefox'
# Open a new instance of Firefox (even if one is already running)
firefox-new-instance() {
  open -n -a "Firefox"
}
alias ffn='firefox-new-instance'
# Open LibreWolf
librewolf() {
  open -a "LibreWolf"
}
# Open a new instance of LibreWolf (even if one is already running)
librewolf-new-instance() {
  open -n -a "LibreWolf"
}
# Open LibreOffice
libreoffice() {
  open -a "LibreOffice"
}
alias office='libreoffice'
# Open Bruno
bruno() {
  open -a "Bruno"
}

# Git Functions
#--------------
# Identify if current directory is a git repository by checking for .git folder or file (to handle both normal and submodule repositories)
in-git-repo() {
  # The function implicitly returns the exit status of the git command (0 for success/true, non-zero for failure/false)
  command git rev-parse --is-inside-work-tree >/dev/null 2>&1
}
not-in-git-repo() {
  ! command git rev-parse --is-inside-work-tree >/dev/null 2>&1
}
git-push-force-with-lease-with-confirmation() {
  if ! in-git-repo; then
    # echo "ERROR: ${PWD##*/} is NOT a git repository"
    echo "ERROR: $(basename "$PWD") is NOT a git repository"
    return 1
  fi
  local currBranch=$(git_current_branch)
  git fetch --all --prune --tags --force > /dev/null 2>&1
  echo -en "Confirm \033[1;31mgit push --force-with-lease\033[0m on branch \033[1;35m$currBranch\033[0m [yes/N]: "
  read -r response
  if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
    echo -e "CANCELLED git push --force-with-lease --force-if-includes"
    return 1
  fi
  git push --force-with-lease --force-if-includes --no-verify
}
alias gpf='git-push-force-with-lease-with-confirmation'
alias gpf!='git-push-force-with-lease-with-confirmation'
git-push-force-with-confirmation() {
  if ! in-git-repo; then
    # echo "ERROR: ${PWD##*/} is NOT a git repository"
    echo "ERROR: $(basename "$PWD") is NOT a git repository"
    return 1
  fi
  local currBranch=$(git_current_branch)
  git fetch --all --prune --tags --force > /dev/null 2>&1
  echo -en "Confirm \033[1;31mgit push --force-with-lease\033[0m on branch \033[1;35m$currBranch\033[0m [yes/N]: "
  read -r response
  if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
    echo -e "CANCELLED git push --force"
    return 1
  fi
  git push --force --no-verify
}
alias gpF!='git-push-force-with-confirmation'
# Delete local branch only (usage: gbd localBranchNameToDelete)
git-delete-local-branch() {
  if [ $# -ne 1 ]; then
    echo "Usage: gbd <local-branch-name-to-delete>"
    return 1
  fi
  local branchToDelete=$1
  if [ "$branchToDelete" = "master" ] || [ "$branchToDelete" = "main" ]; then
    echo -e "ERROR: Cannot delete \033[1;31m$branchToDelete\033[0m"
    return 1
  fi
  # local currBranch=$(git rev-parse --abbrev-ref HEAD)
  local currBranch=$(git_current_branch)
  local didGitStash=false
  if [ "$currBranch" = "$branchToDelete" ]; then
    echo -e "\033[1;31mError: You cannot delete the branch you are currently on\033[0m"
    echo -e "Switching to \033[1;35m$(git_main_branch)\033[0m branch"
    git stash --include-untracked && didGitStash=true
    git checkout $(git_main_branch)
  fi
  echo -en "Confirm DELETION of branch \033[1;31m$branchToDelete\033[0m in \033[1;35mLOCAL\033[0m? [yes/N]: "
  read -r response
  # if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
  # if [[ ! "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
  if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
    echo -e "Branch deletion CANCELLED"
    return 1
  fi
  # echo -e "Deleted \033[1;31mLOCAL\033[0m branch \033[1;31m$branchToDelete\033[0m"
  echo -e "Deleted branch \033[1;31m$branchToDelete\033[0m in \033[1;35mLOCAL\033[0m"
  git branch --delete --force "$branchToDelete"
  if [ "$didGitStash" = true ]; then
    git stash pop
  fi
}
alias gbd='git-delete-local-branch'
alias gbD='git-delete-local-branch'
# Delete remote branch only (usage: gbdr remoteBranchNameToDelete)
git-delete-remote-branch() {
  if [ $# -ne 1 ]; then
    echo "Usage: gbdr <remote-branch-name-to-delete>"
    return 1
  fi
  local branchToDelete=$1
  if [ "$branchToDelete" = "master" ] || [ "$branchToDelete" = "main" ]; then
    echo -e "ERROR: Cannot delete \033[1;31m$branchToDelete\033[0m"
    return 1
  fi
  # local currBranch=$(git rev-parse --abbrev-ref HEAD)
  local currBranch=$(git_current_branch)
  git fetch --all --prune --tags --force > /dev/null 2>&1
  echo -en "Confirm DELETION of branch \033[1;31m$branchToDelete\033[0m in \033[1;35mREMOTE\033[0m? [yes/N]: "
  read -r response
  if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
    echo -e "Branch deletion CANCELLED"
    return 1
  fi
  # echo -e "Deleted \033[1;35mREMOTE\033[0m branch \033[1;31m$branchToDelete\033[0m"
  echo -e "Deleted branch \033[1;31m$branchToDelete\033[0m in \033[1;35mREMOTE\033[0m"
  # git push origin --delete "$branchToDelete"
  git push origin :"$branchToDelete" --no-verify
}
alias gbdr='git-delete-remote-branch'
# Delete both local and remote branch (usage: gbdd branchNameToDeleteInLocalAndRemote)
git-delete-local-and-remote-branch() {
  if [ $# -ne 1 ]; then
    echo "Usage: gbdd <branch-name-to-delete-in-local-and-remote>"
    return 1
  fi
  local branchToDelete=$1
  if [ "$branchToDelete" = "master" ] || [ "$branchToDelete" = "main" ]; then
    echo -e "ERROR: Cannot delete \033[1;31m$branchToDelete\033[0m"
    return 1
  fi
  # local currBranch=$(git rev-parse --abbrev-ref HEAD)
  local currBranch=$(git_current_branch)
  local didGitStash=false
  if [ "$currBranch" = "$branchToDelete" ]; then
    echo -e "\033[1;31mError: You cannot delete the branch you are currently on\033[0m"
    echo -e "Switching to \033[1;35m$(git_main_branch)\033[0m branch"
    git stash --include-untracked && didGitStash=true
    git checkout $(git_main_branch)
  fi
  git fetch --all --prune --tags --force > /dev/null 2>&1
  echo -en "Confirm DELETION of branch \033[1;31m$branchToDelete\033[0m in both \033[1;35mLOCAL\033[0m and \033[1;35mREMOTE\033[0m? [yes/N]: "
  read -r response
  # if [[ ! "$response" =~ ^[yY][eE][sS]$ ]] && [[ ! "$response" =~ ^[yY]$ ]]; then
  # if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
  # if [[ ! "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
  if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
    echo -e "Branch deletion CANCELLED"
    return 1
  fi
  echo -e "DELETED branch \033[1;31m$branchToDelete\033[0m in both \033[1;35mLOCAL\033[0m and \033[1;35mREMOTE\033[0m"
  git branch -D "$branchToDelete" # 2>/dev/null
  git push origin --delete "$branchToDelete" --no-verify
  if [ "$didGitStash" = true ]; then
    git stash pop
  fi
}
alias gbdd='git-delete-local-and-remote-branch'
# gcb newBranch && gco currBranch (used for git worktree workflow) [usage: gcbb newBranch]
gcbb() {
  if [ $# -ne 1 ]; then
    echo "Usage: gcbb <new-branch-name>"
    return 1
  fi
  local newBranch=$1
  if [ "$newBranch" = "$(git_main_branch)" ]; then
    echo -e "ERROR: Cannot create branch \033[1;31m$newBranch\033[0m; it is the default branch"
    return 1
  fi
  # local currBranch=$(git rev-parse --abbrev-ref HEAD)
  local currBranch=$(git_current_branch)
  if [ "$currBranch" = "$newBranch" ] || git show-ref --verify --quiet refs/heads/"$newBranch"; then
    echo -e "ERROR: Branch \033[1;31m$newBranch\033[0m already exists"
    return 1
  fi
  echo -e "Created branch: \033[1;35m$newBranch\033[0m"
  echo -e "Switched back to branch: \033[1;35m$currBranch\033[0m"
  git checkout -b "$newBranch" && git checkout "$currBranch"
}
gundo() {
  if [ $# -ne 1 ]; then
    echo "Usage: gundo <number-of-commits-to-rewind>"
    return 1
  fi
  if ! [[ "$1" =~ ^[1-9][0-9]*$ ]]; then
    echo -e "\033[1;31mERROR: Input must a number > 0\033[0m"
    return 1
  fi
  # totalNumCommits=$(git rev-list --count HEAD)
  # if [ "$1" -gt "$totalNumCommits" ]; then
  #   echo -e "ERROR: Cannot undo \033[1;31m$1\033[0m commits (only \033[1;32m$totalNumCommits\033[0m commits exist)"
  #   return 1
  # fi
  echo -e "Running: \033[1;35mgit reset --mixed HEAD~$1$\033[0m"
  git reset --mixed HEAD~$1
}
git-reset-hard() {
  # if [ $# -gt 0 ]; then
  #   echo -en "Confirm \033[1;31mgit reset --hard $@\033[0m? [yes/N]: "
  # else
  #   echo -en "Confirm \033[1;31mgit reset --hard\033[0m? [yes/N]: "
  # fi
  echo -en "Confirm \033[1;31mgit reset --hard${@:+ $@}\033[0m? [yes/N]: "
  read -r response
  # if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
  # if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
  if [[ ! "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    echo -e "git reset --hard CANCELLED"
    return 1
  fi
  if [ $# -eq 0 ]; then
    git reset --hard && git clean -fd
    return
  fi
  git reset --hard "$@"
}
alias grh='git-reset-hard'
git-reset-hard-and-git-clean() {
  # if [ $# -gt 0 ]; then
  #   echo -en "Confirm \033[1;31mgit reset --hard $@ && git clean -fd\033[0m? [yes/N]: "
  # else
  #   echo -en "Confirm \033[1;31mgit reset --hard && git clean -fd\033[0m? [yes/N]: "
  # fi
  echo -en "Confirm \033[1;31mgit reset --hard${@:+ $@} && git clean -fd\033[0m? [yes/N]: "
  read -r response
  # if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
  # if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
  if [[ ! "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    echo -e "git reset --hard && git clean -fd CANCELLED"
    return 1
  fi
  if [ $# -eq 0 ]; then
    git reset --hard && git clean -fd
    return
  fi
  git reset --hard "$@" && git clean -fd
}
alias grh!='git-reset-hard-and-git-clean'
git-reset-hard-origin() {
  local currBranch=$(git_current_branch)
  echo -en "Confirm \033[1;31mgit reset --hard origin/$currBranch\033[0m? [yes/N]: "
  read -r response
  # if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
  # if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
  if [[ ! "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    echo -e "git reset --hard origin/$currBranch CANCELLED"
    return 1
  fi
  git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch)
}
alias grho='git-reset-hard-origin'
alias greset='git-reset-hard-origin'
git-reset-hard-origin-and-git-clean() {
  local currBranch=$(git_current_branch)
  echo -en "Confirm \033[1;31mgit reset --hard origin/$currBranch && git clean -fd\033[0m? [yes/N]: "
  read -r response
  # if [[ ! "$response" =~ ^[yY][eE][sS]$ ]]; then
  # if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
  if [[ ! "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    echo -e "git reset --hard origin/$currBranch && git clean -fd CANCELLED"
    return 1
  fi
  git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch) && git clean -fd
}
alias grho!='git-reset-hard-origin-and-git-clean'
alias greset!='git-reset-hard-origin-and-git-clean'
safe-git-stash-pop() {
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    # echo -e "ERROR: \033[1;31m${PWD##*/}\033[0m is NOT a git repository, skipping"
    echo -e "ERROR: \033[1;31m$(basename "$PWD")\033[0m is NOT a git repository, skipping"
    return 1
  fi
  local dir=${1:-${PWD##*/}}
  # Try to apply stash without committing it
  if git stash show -p | git apply --check 2>/dev/null; then
    echo -e "\033[1;33mPopping from stash:\033[0m"
    for file in $(git stash show --name-only); do
      echo -e "\033[1;33m- Modified: $file\033[0m"
    done
    git stash pop >/dev/null 2>&1
  else
    echo -e "\033[1;33mWARNING: Stash conflicts detected in\033[0m \033[1;31m$dir\033[0m (use 'git stash show -p' to see changes && use 'git stash pop' when ready to merge)"
  fi
}
# Ask a yes/no question, re-asking until the answer is valid: returns 0 for yes, 1 for no (usage: if prompt-yes-no "Delete it?"; then ...)
prompt-yes-no() {
  if [ $# -ne 1 ]; then
    echo "Usage: prompt-yes-no <question-to-ask>"
    return 2
  fi
  local response
  while true; do
    echo -en "$1 [y/n]: "
    read -r response
    if [[ "$response" =~ ^[yY]([eE][sS])?$ ]]; then
      return 0
    elif [[ "$response" =~ ^[nN][oO]?$ ]]; then
      return 1
    fi
    echo -e "\033[1;31mERROR: Enter 'yes'/'y' or 'no'/'n'\033[0m"
  done
}
# Announce a stash that was deliberately LEFT IN PLACE instead of popped (used by git-update-repos --no-pop)
# $1 = branch the stash was taken from, $2 = 1 if that branch is STILL checked out (so no 'git checkout' is needed before popping)
git-stash-left-in-place() {
  local branch=$1
  local stillOnBranch=${2:-0}
  if [ "$stillOnBranch" -eq 1 ]; then
    echo -e "\033[1;33mStash from \033[1;35m$branch\033[1;33m was NOT popped (use 'git stash list', then 'git stash pop' when ready)\033[0m"
  else
    echo -e "\033[1;33mStash from \033[1;35m$branch\033[1;33m was NOT popped (use 'git stash list', then 'git stash pop' after 'git checkout $branch')\033[0m"
  fi
}
# Pop the stash of the repo in the CURRENT directory: returns 0 when it was popped, 1 when it is STILL on the stash stack
# Note: safe-git-stash-pop prints a warning but still returns 0 when the stash conflicts, so compare refs/stash before and after instead
git-pop-and-verify-stash() {
  local dir=$1
  local stashBefore=$(git rev-parse --quiet --verify refs/stash 2>/dev/null)
  safe-git-stash-pop "$dir"
  local stashAfter=$(git rev-parse --quiet --verify refs/stash 2>/dev/null)
  if [ -n "$stashBefore" ] && [ "$stashBefore" = "$stashAfter" ]; then
    return 1
  fi
  return 0
}
# Remember a repo whose stash was NOT popped, so git-update-repos can list them all once every repo has been processed
# $1 = repo directory, $2 = branch the stash was taken from
# Note: each repo runs in a subshell, so the list has to travel through $GIT_UPDATE_UNPOPPED_STASHES_FILE rather than a variable
git-record-unpopped-stash() {
  if [ -n "$GIT_UPDATE_UNPOPPED_STASHES_FILE" ]; then
    printf '%s\t%s\n' "$1" "$2" >> "$GIT_UPDATE_UNPOPPED_STASHES_FILE"
  fi
}
# Print every repo recorded by git-record-unpopped-stash (prints nothing when every stash was popped)
git-print-unpopped-stashes() {
  local file=$GIT_UPDATE_UNPOPPED_STASHES_FILE
  if [ -z "$file" ] || [ ! -s "$file" ]; then
    return 0
  fi
  echo -e "\033[1;33mStashes that were NOT popped:\033[0m"
  local dir branch
  while IFS=$'\t' read -r dir branch; do
    echo -e "  \033[1;36m$dir\033[0m (stashed from \033[1;35m$branch\033[0m)"
  done < "$file"
  echo -e "\033[1;33mPop each one with 'git stash list', then 'git stash pop' (after 'git checkout <branch>' if that branch is no longer checked out)\033[0m"
}
# Resolve the default branch (master/main) of the repo in the CURRENT directory
# Note: the git_main_branch() override above ALWAYS returns "master", so detect it per-repo instead
git-default-branch() {
  local branch ref
  # The remote's HEAD (e.g. "origin/develop" -> "develop"): trusted as-is for NON master/main defaults, and used as a tie-breaker below
  local remoteHead=$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null)
  remoteHead=${remoteHead#origin/}
  if [ -n "$remoteHead" ] && [ "$remoteHead" != "main" ] && [ "$remoteHead" != "master" ]; then
    echo "$remoteHead"
    return 0
  fi
  # Find each branch, preferring the remote-tracking ref (kept fresh by git fetch) over the local one
  local -A refFor
  for branch in main master; do
    for ref in "refs/remotes/origin/$branch" "refs/heads/$branch"; do
      if git show-ref --verify --quiet "$ref"; then
        refFor[$branch]=$ref
        break
      fi
    done
  done
  # Only one of them exists, so there is nothing to disambiguate
  if [ -n "${refFor[main]}" ] && [ -z "${refFor[master]}" ]; then
    echo main
    return 0
  fi
  if [ -n "${refFor[master]}" ] && [ -z "${refFor[main]}" ]; then
    echo master
    return 0
  fi
  # BOTH main and master exist: return whichever one holds the most recent commit
  if [ -n "${refFor[main]}" ] && [ -n "${refFor[master]}" ]; then
    local mainDate=$(git log -1 --format=%ct "${refFor[main]}" 2>/dev/null)
    local masterDate=$(git log -1 --format=%ct "${refFor[master]}" 2>/dev/null)
    if [ "${mainDate:-0}" -gt "${masterDate:-0}" ]; then
      echo main
    elif [ "${masterDate:-0}" -gt "${mainDate:-0}" ]; then
      echo master
    else
      # Same commit date (e.g. one branch is an exact copy of the other): break the tie with the remote's HEAD, otherwise prefer main
      echo "${remoteHead:-main}"
    fi
    return 0
  fi
  # NEITHER main nor master exists locally or on the remote
  if [ -n "$remoteHead" ]; then
    echo "$remoteHead"
    return 0
  fi
  return 1
}
# Update every git repo in the current directory: git stash --include-untracked -> git checkout master/main -> git pull -> git checkout <original-branch> -> git stash pop
# Pass --checkout-default-branch to REMAIN on master/main instead of checking back out to the original branch (used by gl-repos!)
# Pass --pop/--no-pop to force/skip the final git stash pop; when omitted it defaults to --no-pop with --checkout-default-branch (the stash
# belongs to the original branch, NOT to master/main) and to --pop otherwise. A LEFT IN PLACE stash must be popped manually (see git-stash-left-in-place)
git-update-repos() {
  local stayOnDefaultBranch=0
  # -1 = not specified on the command line, so derive it from --checkout-default-branch below
  local popStash=-1
  while [ $# -gt 0 ]; do
    case "$1" in
      --checkout-default-branch) stayOnDefaultBranch=1 ;;
      --pop) popStash=1 ;;
      --no-pop) popStash=0 ;;
      *)
        echo -e "ERROR: Unknown option \033[1;31m$1\033[0m (expected --checkout-default-branch, --pop or --no-pop)"
        return 1
        ;;
    esac
    shift
  done
  if [ "$popStash" -eq -1 ]; then
    if [ "$stayOnDefaultBranch" -eq 1 ]; then
      popStash=0
    else
      popStash=1
    fi
  fi
  # Collects the repos whose stash was NOT popped, for the summary printed at the very end (see git-record-unpopped-stash)
  local GIT_UPDATE_UNPOPPED_STASHES_FILE=$(mktemp)
  for dir in */; do
    # [ -d "$dir" ] || continue
    if [ ! -d "$dir" ]; then
      continue
    fi
    # Strip trailing slash
    dir=${dir%/}
    # Wrap the operations for each directory within a subshell ( ... ) to safely isolate directory changes, eliminating the need to track and cd back to $startDir.
    (
      cd "$dir" || exit
      if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        echo -e "\033[1;36m$dir\033[0m is NOT a git repository, skipping"
        exit
      fi
      echo -e "Updating: \033[1;36m$dir\033[0m"
      # Use symbolic-ref (NOT git_current_branch) so a detached HEAD returns empty instead of a commit SHA
      local currBranch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null)
      if [ -z "$currBranch" ]; then
        echo -e "\033[1;33mWARNING: \033[1;36m$dir\033[1;33m is in DETACHED HEAD state, skipping\033[0m"
        exit
      fi
      git fetch --all --prune --tags --force >/dev/null 2>&1
      local defaultBranch=$(git-default-branch)
      if [ -z "$defaultBranch" ]; then
        echo -e "\033[1;33mWARNING: Could NOT determine the master/main branch of \033[1;36m$dir\033[1;33m, skipping\033[0m"
        exit
      fi
      local stashed=0
      # Only the EMPTINESS of the status matters, so stop at the first line: a repo with a huge untracked directory
      # (node_modules, build output, ...) prints one line per file, and buffering all of them just to test -n is wasteful
      if [ -n "$(git status --porcelain | head -n 1)" ]; then
        git stash --include-untracked >/dev/null 2>&1 && stashed=1
      fi
      if [ "$currBranch" != "$defaultBranch" ]; then
        if ! git checkout "$defaultBranch" >/dev/null 2>&1; then
          echo -e "\033[1;31mERROR: Failed to checkout $defaultBranch\033[0m"
          if [ "$stashed" -eq 1 ]; then
            # The checkout failed, so $currBranch is STILL checked out no matter what --checkout-default-branch asked for
            if [ "$popStash" -eq 1 ]; then
              git-pop-and-verify-stash "$dir" || git-record-unpopped-stash "$dir" "$currBranch"
            else
              git-stash-left-in-place "$currBranch" 1
              git-record-unpopped-stash "$dir" "$currBranch"
            fi
          fi
          exit 1
        fi
        echo -e "Switched to branch: \033[1;35m$defaultBranch\033[0m"
      fi
      # Buffer BOTH streams (git prints its "From <remote>"/branch summary to stderr) and replay them only when the pull FAILS,
      # so real failures (authentication, rebase conflicts, ...) are still printed while a successful pull stays silent
      # A pull can print thousands of lines (one per updated ref, per rebased commit, ...), so pipe through tail and keep only the
      # LAST 10: the fatal/CONFLICT line that explains the failure is at the END, everything before it is progress noise
      local pullOutput
      # pipefail (set inside the command substitution's OWN subshell, so it does not leak) makes 'if' test git pull, NOT tail
      if ! pullOutput=$(set -o pipefail; git pull --rebase --autostash 2>&1 | tail -n 10); then
        echo -e "\033[1;31mERROR: Failed to pull \033[1;35m$defaultBranch\033[0m"
        if [ -n "$pullOutput" ]; then
          # A full 10 lines back means tail almost certainly dropped some, so say so instead of printing a silently clipped log
          if [ "$(echo "$pullOutput" | wc -l)" -ge 10 ]; then
            echo -e "\033[1;33m(output truncated to the last 10 lines, run 'git pull' in the repo for the full output)\033[0m" >&2
          fi
          echo "$pullOutput" >&2
        fi
      fi
      if [ "$stayOnDefaultBranch" -eq 0 ] && [ "$currBranch" != "$defaultBranch" ]; then
        if ! git checkout "$currBranch" >/dev/null 2>&1; then
          echo -e "\033[1;31mERROR: Failed to checkout back to $currBranch (stash left in place, use 'git stash list')\033[0m"
          if [ "$stashed" -eq 1 ]; then
            git-record-unpopped-stash "$dir" "$currBranch"
          fi
          exit 1
        fi
        echo -e "Switched back to branch: \033[1;35m$currBranch\033[0m"
      fi
      if [ "$stashed" -eq 1 ]; then
        # NOTE: when staying on $defaultBranch, popping applies the stash to a DIFFERENT branch than the one it came from (safe-git-stash-pop refuses if it conflicts)
        if [ "$popStash" -eq 1 ]; then
          git-pop-and-verify-stash "$dir" || git-record-unpopped-stash "$dir" "$currBranch"
        else
          if [ "$stayOnDefaultBranch" -eq 1 ] && [ "$currBranch" != "$defaultBranch" ]; then
            git-stash-left-in-place "$currBranch"
          else
            git-stash-left-in-place "$currBranch" 1
          fi
          git-record-unpopped-stash "$dir" "$currBranch"
        fi
      fi
    )
    echo ""
  done
  git-print-unpopped-stashes
  rm -f "$GIT_UPDATE_UNPOPPED_STASHES_FILE"
}
gl-repos() {
  local -a args
  if prompt-yes-no "STAY on the \033[1;35mmaster/main\033[0m branch of each repo?"; then
    args+=(--checkout-default-branch)
  fi
  if prompt-yes-no "POP from stash once each repo is updated?"; then
    args+=(--pop)
  else
    args+=(--no-pop)
  fi
  echo ""
  git-update-repos "${args[@]}"
}
# Same as gl-repos, but WITHOUT the prompts: stays on the master/main branch instead of checking back out to the original branch (any stash is left unpopped)
gl-repos-reset() {
  git-update-repos --checkout-default-branch --no-pop
}
git-local-only-branches() {
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    # echo -e "ERROR: \033[1;31m${PWD##*/}\033[0m is NOT a git repository" >&2
    echo -e "ERROR: \033[1;31m$(basename "$PWD")\033[0m is NOT a git repository" >&2
    return 1
  fi
  if ! git fetch --all --prune --tags --force >/dev/null 2>&1; then
    echo -e "ERROR: Failed to fetch updates from remote" >&2
    return 1
  fi
  echo -e "LOCAL branches with NO remote/upstream counterpart:"
  # Use awk to process formatted output:
  # - Branches with no upstream return 1 field (the branch name).
  # - Branches with a deleted upstream return 2 fields: "branch_name [gone]".
  git for-each-ref --sort=-committerdate --format='%(refname:short) %(upstream:track)' refs/heads/ | awk '{
    if (NF == 1 || $2 == "[gone]") {
      printf "  \033[1;35m%s\033[0m\n", $1
    }
  }'
}
alias gbl='git-local-only-branches'
alias gb-local-only='git-local-only-branches'
alias gb-norem='git-local-only-branches'
alias gb-no-remote='git-local-only-branches'
git-delete-branches-with-no-upstream() {
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo -e "ERROR: \033[1;31m$(basename $(pwd))\033[0m is NOT a git repository"
    return 1
  fi
  if ! git fetch --all --prune --tags --force &>/dev/null; then
    echo -e "ERROR: Failed to fetch updates from remote"
    return 1
  fi
  git for-each-ref --sort=-committerdate --format='%(refname:short)' refs/heads/ | while IFS= read -r branch; do
    # Check if branch has no upstream
    if ! git rev-parse --verify "${branch}@{u}" >/dev/null 2>&1; then
      echo -n "Delete branch '\033[1;35m$branch\033[0m'? [y/N]: "
      read -r response
      if [[ "$response" =~ ^[Yy]([Ee][Ss])?$ ]]; then
        echo -e "\033[1;31mDeleted: $branch\033[0m"
        git branch -D "$branch"
      else
        echo -e "\033[1;32mKept: $branch\033[0m"
      fi
    fi
  done
}
alias gbd-norem='git-delete-branches-with-no-upstream'
alias gbd-no-remote='git-delete-branches-with-no-upstream'
git-delete-branches--with-no-upstream-auto() {
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo -e "ERROR: \033[1;31m$(basename $(pwd))\033[0m is NOT a git repository"
    return 1
  fi
  if ! git fetch --all --prune --tags --force &>/dev/null; then
    echo -e "ERROR: Failed to fetch updates from remote"
    return 1
  fi
  git for-each-ref --sort=-committerdate --format='%(refname:short)' refs/heads/ | while IFS= read -r branch; do
    # Check if branch has no upstream
    if ! git rev-parse --verify "${branch}@{u}" >/dev/null 2>&1; then
      echo -e "\033[1;31mDeleted: $branch\033[0m"
      git branch -D "$branch"
    fi
  done
}
git-worktree-add() {
  if ! [ -d ".git" ]; then
    echo -e "ERROR: \033[1;31m$(basename $(pwd))\033[0m is NOT a git repository"
    return 1
  fi
  if [ $# -ne 2 ]; then
    echo "Usage:"
    echo -e "\033[1;32mgwta ../<target-branch-directory> <target-branch>\033[0m"
    return 1
  fi
  if ! [ -d ".git" ]; then
    echo -e "ERROR: \033[1;31m$(basename $(pwd))\033[0m is NOT the ROOT git repository"
    return 1
  fi
  local repoName=$(basename $(pwd))
  if [ -d "$1" ]; then
    echo -e "ERROR: Directory \033[1;31m$1\033[0m ALREADY exists"
    return 1
  fi
  if ! git rev-parse --verify "$2" >/dev/null 2>&1; then
    echo -e "ERROR: Branch \033[1;31m$2\033[0m does NOT exist"
    return 1
  fi
  echo -e "Created Git Worktree: \033[1;36m$1\033[0m on branch \033[1;35m$2\033[0m"
  git worktree add "$1" "$2"
}
alias gwta='git-worktree-add'
git-worktree-remove() {
  if [ $# -ne 1 ]; then
    echo "Usage: \033[1;32mgwtr ../<target-branch-directory>\033[0m"
    return 1
  fi
  # Special case: if $1 is exactly ".", remove the current worktree directory
  if [ "$1" = "." ]; then
    echo -e "\033[1;31mRemoved\033[0m Git Worktree: \033[1;31m$(basename $(pwd))\033[0m"
    git worktree remove -f .
    return 0
  fi
  if ! [ -d ".git" ]; then
    echo -e "ERROR: \033[1;31m$(basename $(pwd))\033[0m is NOT the ROOT git repository"
    return 1
  fi
  echo -e "\033[1;31mRemoved\033[0m Git Worktree: \033[1;31m$dirname\033[0m"
  git worktree remove -f "$dirname"
}
alias gwtr='git-worktree-remove'
# Resolve a branch to a ref, preferring the remote-tracking branch (what the PR actually contains) over the local one
_git-resolve-ref() {
  if git rev-parse --verify --quiet "refs/remotes/origin/$1" >/dev/null; then
    echo "origin/$1"
  elif git rev-parse --verify --quiet "$1^{commit}" >/dev/null; then
    echo "$1"
  else
    return 1
  fi
}
# Print the path of the MAIN worktree of the repo containing $1 (defaults to the current directory, also works from inside a linked worktree)
_git-main-worktree() {
  local firstLine=$(git -C "${1:-.}" worktree list --porcelain 2>/dev/null | head -n 1)
  [[ -n "$firstLine" ]] && echo "${firstLine#worktree }"
}
# Path of a git-diff-branch review worktree: sibling of the main worktree named git-diff-<source>-<target> ('/' becomes '-')
_git-diff-branch-worktree-path() {
  local src="${2#origin/}" tgt="${3#origin/}"
  echo "${1:h}/git-diff-${src//\//-}-${tgt//\//-}"
}
# Review a PR in VSCode with its changes shown as STAGED in the Source Control sidebar
# Creates a detached worktree ../git-diff-<source>-<target> at <source>, then soft-resets it to the merge-base with origin/<target>,
# so the staged diff matches the PR's "Files changed" tab (target defaults to the most recent master/main on origin, see git-default-branch)
# (usage: git-diff-branch feature/LOCDE-5700 [main])
# (usage: git-diff-branch curr [main] -> uses the current LOCAL branch, including unpushed commits, as the source branch)
git-diff-branch() {
  if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo -e "Usage: \033[1;32mgit-diff-branch <source-branch|curr> [target-branch]\033[0m (target defaults to the most recent master/main on origin)"
    return 1
  fi
  if ! in-git-repo; then
    echo -e "ERROR: \033[1;31m$(basename "$PWD")\033[0m is NOT a git repository"
    return 1
  fi
  local mainWorktree=$(_git-main-worktree)
  local src="$1" tgt srcRef tgtRef mergeBase wtPath shortStat
  if [[ "$src" == "curr" ]]; then
    if ! src=$(git symbolic-ref --quiet --short HEAD); then
      echo -e "ERROR: HEAD is \033[1;31mDETACHED\033[0m, there is NO current branch to use as the source branch"
      return 1
    fi
    # Use the LOCAL branch (NOT origin/<branch>) so unpushed commits are included
    srcRef="$src"
    echo -e "Using current branch \033[1;35m$src\033[0m as the source branch"
  fi
  # Fetch BEFORE resolving anything, so origin/<target> (and the master/main default) reflect the latest remote state
  echo -e "Fetching latest from origin..."
  if ! git fetch --all --prune --tags --force >/dev/null 2>&1; then
    echo -e "\033[1;33mWARNING: git fetch FAILED, comparing against the existing (possibly stale) local refs\033[0m"
  fi
  tgt="${2:-$(git-default-branch)}"
  if [[ -z "$tgt" ]]; then
    echo -e "ERROR: Could NOT determine the master/main branch, pass the target branch explicitly"
    return 1
  fi
  if [[ -z "$srcRef" ]] && ! srcRef=$(_git-resolve-ref "$src"); then
    echo -e "ERROR: Source branch \033[1;31m$src\033[0m does NOT exist"
    return 1
  fi
  if ! tgtRef=$(_git-resolve-ref "$tgt"); then
    echo -e "ERROR: Target branch \033[1;31m$tgt\033[0m does NOT exist"
    return 1
  fi
  if [[ "$tgtRef" != origin/* ]]; then
    echo -e "\033[1;33mWARNING: \033[1;35m$tgt\033[1;33m does NOT exist on origin, comparing against the LOCAL ref\033[0m"
  fi
  # Diff against the merge-base (NOT the target's tip), otherwise commits merged into the target
  # after the PR branched off would show up as staged reverts
  if ! mergeBase=$(git merge-base "$tgtRef" "$srcRef"); then
    echo -e "ERROR: \033[1;31m$srcRef\033[0m and \033[1;31m$tgtRef\033[0m have NO common ancestor"
    return 1
  fi
  wtPath=$(_git-diff-branch-worktree-path "$mainWorktree" "$src" "$tgt")
  # Forget worktrees whose directory was deleted by hand, so their path can be reused
  git -C "$mainWorktree" worktree prune
  if [[ ! -e "$wtPath" ]]; then
    git -C "$mainWorktree" worktree add --quiet --detach "$wtPath" "$srcRef" || return 1
    git -C "$wtPath" reset --quiet --soft "$mergeBase" || return 1
  elif ! git -C "$mainWorktree" worktree list --porcelain | command grep -qxF "worktree $wtPath"; then
    echo -e "ERROR: \033[1;31m$wtPath\033[0m already exists and is NOT a worktree of \033[1;35m$(basename "$mainWorktree")\033[0m"
    return 1
  elif prompt-yes-no "Worktree \033[1;36m$wtPath\033[0m ALREADY exists. Refresh it to the latest \033[1;35m$srcRef\033[0m (DISCARDS local edits)?"; then
    git -C "$wtPath" reset --quiet --hard "$srcRef" && git -C "$wtPath" clean -fdq && git -C "$wtPath" reset --quiet --soft "$mergeBase" || return 1
  else
    echo -e "Keeping the EXISTING worktree as is"
  fi
  shortStat=$(git -C "$wtPath" diff --cached --shortstat)
  shortStat=${shortStat# }
  echo -e "Worktree:  \033[1;36m$wtPath\033[0m"
  echo -e "Reviewing: \033[1;35m$srcRef\033[0m into \033[1;35m$tgtRef\033[0m (merge-base \033[1;33m$(git -C "$wtPath" rev-parse --short HEAD)\033[0m)"
  echo -e "Staged:    ${shortStat:-\033[1;33mNO changes\033[0m}"
  command code "$wtPath"
  echo -e "Once the PR review is done, delete the worktree with:"
  printf '\033[1;31m%s\033[0m\n' "git -C ${(q)mainWorktree} worktree remove --force ${(q)wtPath}"
  echo -e "or simply run \033[1;32mgit-diff-branch-rm\033[0m (inside the worktree removes it, inside the repo or the folder holding your repos picks from a list)"
}
alias g-diff-branch='git-diff-branch'
alias gdb='git-diff-branch'
alias pr-diff='git-diff-branch'
alias pr-review='git-diff-branch'
# Delete git-diff-branch review worktree(s), ONLY asking for confirmation when one has edits beyond the PR's staged changes
# (usage: git-diff-branch-rm                       -> inside a git-diff-* worktree: removes it (stepping out of it first)
#                                                     inside a repo: fzf multi-select of that repo's git-diff-* worktrees
#                                                     anywhere else: fzf multi-select of the git-diff-* worktrees in the current directory (e.g. the folder holding your repos))
# (usage: git-diff-branch-rm <source|curr> [target] -> removes ../git-diff-<source>-<target>, target defaults to the most recent master/main)
git-diff-branch-rm() {
  if [[ $# -gt 2 ]]; then
    echo -e "Usage: \033[1;32mgit-diff-branch-rm [source-branch|curr] [target-branch]\033[0m"
    return 1
  fi
  local wt mainWorktree currWorktree
  local -a targets candidates
  if [[ $# -ge 1 ]]; then
    if ! in-git-repo; then
      echo -e "ERROR: \033[1;31m$(basename "$PWD")\033[0m is NOT a git repository (run \033[1;32mgit-diff-branch-rm\033[0m with NO arguments to pick from a list)"
      return 1
    fi
    local src="$1"
    if [[ "$src" == "curr" ]] && ! src=$(git symbolic-ref --quiet --short HEAD); then
      echo -e "ERROR: HEAD is \033[1;31mDETACHED\033[0m, there is NO current branch"
      return 1
    fi
    targets=("$(_git-diff-branch-worktree-path "$(_git-main-worktree)" "$src" "${2:-$(git-default-branch)}")")
  elif in-git-repo; then
    mainWorktree=$(_git-main-worktree)
    currWorktree=$(git rev-parse --show-toplevel)
    if [[ "$currWorktree" != "$mainWorktree" && "${currWorktree:t}" == git-diff-* ]]; then
      targets=("$currWorktree")
    else
      for wt in ${(f)"$(git worktree list --porcelain | sed -n 's/^worktree //p')"}; do
        [[ "$wt" != "$mainWorktree" && "${wt:t}" == git-diff-* ]] && candidates+=("$wt")
      done
    fi
  else
    # NOT inside a repo, so look for review worktrees directly below the current directory
    # (a linked worktree has a .git FILE pointing back at its main repo, unlike a normal clone's .git directory)
    for wt in git-diff-*(N/); do
      [[ -f "$wt/.git" ]] && candidates+=("${wt:A}")
    done
  fi
  if (( ${#targets} == 0 )); then
    if (( ${#candidates} == 0 )); then
      echo -e "\033[1;32mNO git-diff-* worktrees to remove\033[0m"
      return 0
    fi
    # Preview = the worktree's main repo (first line) followed by the PR's staged files
    targets=(${(f)"$(printf '%s\n' "${candidates[@]}" | fzf -m --prompt='Remove worktree(s)> ' --header='TAB = select, CTRL-A = select all' --bind 'ctrl-a:select-all' --preview 'git -C {} worktree list | head -n 1; git -C {} diff --cached --stat --color=always' --preview-window=down,60%)"})
    if (( ${#targets} == 0 )); then
      echo -e "Worktree removal CANCELLED"
      return 1
    fi
  fi
  for wt in "${targets[@]}"; do
    if [[ ! -d "$wt" ]]; then
      echo -e "ERROR: Worktree \033[1;31m$wt\033[0m does NOT exist"
      continue
    fi
    # Resolve the repo PER worktree: outside a repo, the selected worktrees can belong to DIFFERENT repos
    mainWorktree=$(_git-main-worktree "$wt")
    if [[ -z "$mainWorktree" || "$mainWorktree" == "$wt" ]]; then
      echo -e "ERROR: \033[1;31m$wt\033[0m is NOT a linked git worktree, skipping"
      continue
    fi
    # Only ask for confirmation if there are edits beyond the PR's staged changes
    if ! git -C "$wt" diff --quiet || [[ -n "$(git -C "$wt" ls-files --others --exclude-standard | head -n 1)" ]]; then
      if ! prompt-yes-no "\033[1;33m$wt\033[0m has local edits beyond the PR's staged changes. DELETE anyway?"; then
        echo -e "Kept \033[1;32m$wt\033[0m"
        continue
      fi
    fi
    # Step out first if the shell is inside the worktree being deleted
    [[ "${PWD:A}/" == "$wt/"* ]] && cd "$mainWorktree"
    git -C "$mainWorktree" worktree remove --force "$wt" && echo -e "\033[1;31mRemoved\033[0m worktree \033[1;31m$wt\033[0m"
  done
}
alias g-diff-branch-rm='git-diff-branch-rm'
alias gdbrm='git-diff-branch-rm'
alias pr-diff-rm='git-diff-branch-rm'
alias pr-review-rm='git-diff-branch-rm'

# Git Aliases
#------------
# alias gbd!='git branch -D'
# alias gbl='git blame -w' # OhMyZsh default alias (overridden by git-local-only-branches)
alias gb-rem='git branch -r'
alias gb-remote='git branch -r'
alias gc!='git commit --verbose --amend' # git add <files> && gc!
alias gclean='git reset --hard && git clean -fd'
alias gclean!='git reset --hard && git clean -fdx'
alias gcleano='git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch) && git clean -fd'
alias gcleano!='git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch) && git clean -fdx'
alias gcmsg!='git commit --amend -m'
alias gf='git fetch --all --prune --tags --force'
alias gf!='git fetch --all --prune --tags --force'
alias gfa='git fetch --all --prune --tags --force'
alias gfa!='git fetch --all --prune --tags --force'
alias gl='git pull --rebase --autostash'
alias gl!='git fetch --all --prune --tags --force && git pull --rebase --autostash'
alias glo='git log --pretty="%C(yellow)%h %C(cyan)%cd %C(red)%aN %Creset%s%C(green)%d" --date=format:"%d/%m/%y %I:%M%p"'
alias glo24='git log --pretty="%C(yellow)%h %C(cyan)%cd %C(red)%aN %Creset%s%C(green)%d" --date=format:"%d/%m/%y %H:%M"'
alias glof='git log --pretty="%C(yellow)%H %C(cyan)%cd %C(red)%aN %Creset%s%C(green)%d" --date=format:"%d/%m/%y %H:%M"'
# alias glo2='git log --graph --oneline --decorate --pretty="%C(yellow)%h %C(cyan)%cd %C(red)%aN %Creset%s%C(green)%d" --date=format:"%d/%m/%y %I:%M%p"'
# alias glo3='git log --pretty="%C(yellow)%h %C(cyan)%cd %C(magenta)%aN %Creset%s%C(green)%d" --date=format:"%d/%m/%y %I:%M:%S%p"'
alias gmv='git mv'
alias grem='git remote -v'
alias gremote='git remote -v'
alias grename='git mv'
alias grmf='git rm -f'
alias grmt='git remote -v'
# alias greset='git reset --hard && git clean -fd'
# alias greseth='git reset --hard && git clean -fd'
# alias greset!='git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch) && git clean -fdx'
# alias greseto!='git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch) && git clean -fdx'
# alias gresetho!='git fetch --all --prune --tags --force && git reset --hard origin/$(git_current_branch) && git clean -fdx'
alias git-show-quick='git show --compact-summary --oneline'
alias git-show-full='git show'
alias gshow-quick='git show --compact-summary --oneline'
alias gshow-full='git show'
alias gsth='git stash --include-untracked'
alias gstp='git stash pop'
alias gundo1='git reset --mixed HEAD~1'
alias gundo!='git reset --hard ORIG_HEAD' # Undo's the gundo (note: ORIG_HEAD is a reference that points to the previous state of HEAD before disruptive operations like git reset, git rebase, git merge)
alias gwtl='git worktree list' # (cd my-repo || cd target-branch-dir) && gwtl
# alias gwta='git worktree add' # cd my-repo && gwta ../target-branch-dir target-branch
# alias gwtr='git worktree remove' # (cd my-repo && gwtr ../target-branch-dir) || (cd target-branch-dir && gwtr .)

# cd Aliases
#-----------
alias b='cd ..'
alias cdd='cd ~/dev/github'
alias cd1='cd ~/dev/github'
alias cd2='cd ~/dev/github28'

# Aliases
#--------
# alias cpuhogs='ps wwaxr -o pid,stat,%cpu,%mem,time,command | head -10' # Show Top 10 CPU Hogs
# alias gcp='(){ ga . && gc -m $1 && gp; }'
# alias kill='kill -9'
# alias ll='ls -AlF --color=auto'
# alias memhogs='ps wwaxm -o pid,stat,vsize,rss,time,command | head -10' # Show Top 10 Memory Hogs
# alias c='claude'
alias br='brew'
alias cls='clear'
alias cude='codium'
alias egrep='egrep --color=always -i'
alias finder='open'
alias fgrep='fgrep --color=always -i'
alias g++='g++-16'
alias gcc='gcc-16'
# alias g++='/opt/local/bin/g++-mp-15' # macOS Intel
# alias gcc='/opt/local/bin/gcc-mp-15' # macOS Intel
alias grep='command grep --color=always -i'
alias grepe='command grep --color=always -iP' # -iE (for FreeBSD/macOS) && -iP (for GNU/Linux) && 'command' to prevent alias expansion for grep alias above
alias grepp='command grep --color=always -iP'
alias grepr='command grep --color=always -iP'
alias grepi='command grep --color=always -i'
alias kc='kilo'
alias ll='command ls -AoF --color=auto'
alias ls='command ls --color=auto'
alias lsd='command ls -Aod --color=auto */'
alias lsda='command ls -Aod --color=auto .*/ */'
alias mv='command mv -v'
alias n='npm'
alias n-outdated='npm outdated'
alias n-outdated-g='npm outdated -g'
alias n-update='npm outdated'
alias n-update-g='npm outdated -g'
alias n-upgrade='npm update'
alias n-upgrade-g='npm update -g'
alias p='pnpm'
alias p-outdated='pnpm outdated'
alias p-outdated-g='pnpm outdated -g'
alias p-upgrade='pnpm upgrade'
alias p-upgrade-g='pnpm upgrade -g'
alias port-outdated='sudo port selfupdate && sudo port outdated'
alias port-update='sudo port selfupdate && sudo port outdated'
alias port-upgrade='sudo port upgrade outdated'
alias now='date +"%Y-%m-%d %H:%M:%S"'
alias rezsh='source ~/.zshrc'
# alias timeis='date +"%Y-%m-%d@%H:%M:%S"'
alias untar='tar -xvf'
alias zshrc='codium ~/ && codium ~/.zshrc'

# Bitwarden/Windows OpenSSH agent into WSL
#export SSH_AUTH_SOCK=$HOME/.ssh/agent.sock
#if [ ! -S "$SSH_AUTH_SOCK" ]; then
#    rm -f "$SSH_AUTH_SOCK"
#    setsid -f socat \
#        UNIX-LISTEN:"$SSH_AUTH_SOCK",mode=600,reuseaddr \
#        EXEC:"/mnt/c/.bin/npiperelay.exe -ei -s //./pipe/openssh-ssh-agent"
#fi

alias ssh='/mnt/c/Windows/System32/OpenSSH/ssh.exe -F ~/.ssh/config'
alias scp='/mnt/c/Windows/System32/OpenSSH/scp.exe -F ~/.ssh/config'
alias sftp='/mnt/c/Windows/System32/OpenSSH/sftp.exe -F ~/.ssh/config'
alias ssh-add='/mnt/c/Windows/System32/OpenSSH/ssh-add.exe'
alias ssh-keygen='/mnt/c/Windows/System32/OpenSSH/ssh-keygen.exe'

# Pyenv Load
export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

# Flux Completion
. <(flux completion zsh)

# NVM
[ -z "$NVM_DIR" ] && export NVM_DIR="$HOME/.nvm"
source /usr/share/nvm/nvm.sh
source /usr/share/nvm/bash_completion

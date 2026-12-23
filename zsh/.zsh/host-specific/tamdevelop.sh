if [[ "$TERM_PROGRAM" == "vscode" ]]; then
  exec bash
fi

export PATH="$PATH:$HOME/.cargo/bin"

export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$PATH:$HOME/.dotnet"
export PATH="$PATH:$HOME/.dotnet/tools"

source /usr/share/nvm/init-nvm.sh

source <(talhelper completion zsh)

source <(sops completion zsh)
export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt

export PATH="$HOME/.local/bin:$PATH"


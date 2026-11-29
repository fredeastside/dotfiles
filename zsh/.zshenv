# Sourced for every zsh (interactive and non-interactive). Keep it fast and
# side-effect free.

# Rust: cargo/rustup binaries.
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# nvm: set NVM_DIR here so non-interactive shells (scripts, hooks, statusline)
# can resolve it. nvm.sh itself is lazy-loaded in .zshrc.
export NVM_DIR="$HOME/.nvm"

# Put the newest nvm-managed node on PATH without sourcing nvm.sh.
if [[ -d "$NVM_DIR/versions/node" ]]; then
  _nvm_node_bin=("$NVM_DIR"/versions/node/*/bin(N-om[1]))
  [[ -n "${_nvm_node_bin[1]:-}" ]] && path=("${_nvm_node_bin[1]}" $path)
  unset _nvm_node_bin
fi

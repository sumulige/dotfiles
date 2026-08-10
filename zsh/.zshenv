# =============================================================================
# Zsh Environment (loaded by ALL shells - interactive and non-interactive)
# =============================================================================
# Keep this file minimal for performance

# Prepend a path only if the directory exists and is not already present.
path_prepend_if_dir() {
  [[ -d "$1" ]] || return 0
  case ":$PATH:" in
    *":$1:"*) ;;
    *) export PATH="$1:$PATH" ;;
  esac
}

# Cargo (Rust)
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# Shared PATH entries.
# Keep fnm's default alias bin on PATH so global npm CLIs such as `pi`
# are available before fnm lazy loading runs in interactive shells.
path_prepend_if_dir "$HOME/.local/share/fnm"
path_prepend_if_dir "$HOME/.npm-global/bin"
path_prepend_if_dir "$HOME/.local/share/fnm/aliases/default/bin"
path_prepend_if_dir "$HOME/.local/bin"
path_prepend_if_dir "$HOME/.opencode/bin"
path_prepend_if_dir "$HOME/.antigravity/antigravity/bin"
path_prepend_if_dir "$HOME/.antigravity-ide/antigravity-ide/bin"
path_prepend_if_dir "$HOME/.lmstudio/bin"

# Non-interactive shell: initialize fnm immediately
# (scripts, subprocesses, IDE terminals, etc.)
if [[ ! -o interactive && -x "$(command -v fnm)" ]]; then
  _fnm_state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/fnm_multishells"
  if mkdir -p "$_fnm_state_dir" 2>/dev/null && touch "$_fnm_state_dir/.write_test" 2>/dev/null; then
    rm -f "$_fnm_state_dir/.write_test"
    eval "$(fnm env --shell zsh)"
  fi
fi

unfunction path_prepend_if_dir 2>/dev/null

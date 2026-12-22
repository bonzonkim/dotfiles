export BUN_INSTALL="$HOME/.bun"
export OPS_DIR="$HOME/.ops"

# brew shellenv puts its paths ahead of nix
typeset -U path
path=(
  "$HOME/.local/bin"
  "$HOME/.asdf/shims"
  "$BUN_INSTALL/bin"
  "${KREW_ROOT:-$HOME/.krew}/bin"
  "$HOME/.antigravity/antigravity/bin"
  "$OPS_DIR/bin"
  "/etc/profiles/per-user/$USER/bin"
  /run/current-system/sw/bin
  $path
  /Applications/Obsidian.app/Contents/MacOS
)

[ -r "$HOME/.asdf/plugins/golang/set-env.zsh" ] && source "$HOME/.asdf/plugins/golang/set-env.zsh"
[ -x "$HOME/.asdf/shims/kubectl" ] && source <(kubectl completion zsh)
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"
[ -r "$OPS_DIR/scripts/bash_completion.sh" ] && source "$OPS_DIR/scripts/bash_completion.sh"

export OPENCODE_EXPERIMENTAL_BACKGROUND_SUBAGENTS=true
export OPENCODE_ENABLE_EXA=1

export CLAUDE_CODE_ENABLE_TELEMETRY=1
export OTEL_METRICS_EXPORTER=otlp
export OTEL_LOGS_EXPORTER=otlp
export OTEL_EXPORTER_OTLP_PROTOCOL=grpc
export OTEL_EXPORTER_OTLP_ENDPOINT=http://localhost:4317

# API keys, kept outside git and the world-readable nix store
[ -r "$HOME/.config/zsh/secrets.zsh" ] && source "$HOME/.config/zsh/secrets.zsh"

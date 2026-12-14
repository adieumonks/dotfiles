# gcloud SDKの場所（Homebrewのcask「gcloud-cli」が置く場所。gcloudが無いMacでは以下の読み込みを飛ばす）
GCLOUD_SDK_DIR="/opt/homebrew/share/google-cloud-sdk"

# gcloudのPATH設定（kubectlはgcloud SDKのコンポーネントなので補完生成より先に通す）
if [[ -r "$GCLOUD_SDK_DIR/path.zsh.inc" ]]; then
  source "$GCLOUD_SDK_DIR/path.zsh.inc"
fi

# kubectlコマンド補完（fpathに生成し、kubectl更新時のみ再生成）
# バイナリのmtimeはzip展開由来で1980年固定のため、更新時に書き換わるbinディレクトリで判定する
if (( $+commands[kubectl] )) && [[ ! -f "$HOME/.zsh/completions/_kubectl" || "${commands[kubectl]:h}" -nt "$HOME/.zsh/completions/_kubectl" ]]; then
  kubectl completion zsh > "$HOME/.zsh/completions/_kubectl"
fi

# completion
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit;
else
  compinit -C;
fi;

# gcloudコマンド補完
if [[ -r "$GCLOUD_SDK_DIR/completion.zsh.inc" ]]; then
  source "$GCLOUD_SDK_DIR/completion.zsh.inc"
fi

# ===========================================================
# [Modern CLI replacements]
# ==========================================================
#
#  [better ls]
alias ls='eza --icons'

# [Detailed listing]
alias ll='eza -lh --icons --git'

#[Detailed listing including hidden files]
alias la='eza -lah --icons --git'

# [Tree view]
alias tree='eza --tree --icons'

# [Reuse ls completions for eza (avoids defining a separate completion function)]
compdef eza=ls 

# [Better cat (bat on Arch)]
if command -v bat >/dev/null 2>&1; then
	alias cat='bat'
elif command -v batcat >/dev/null 2>&1; then
	alias bat='batcat'
	alias cat='batcat'
fi 

# ================================================================
# [CORE UTILITIES]
# =================================================================

alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'

# =================================================================
# [Navigation]
# ==================================================================

alias -- -='cd _'

# ================================================================
# [Editor]
# =================================================================
alias vim='nvim'

# ===============================================================
# [GIT]
# ================================================================
alias glog='PAGGER="less -F -X" git log' # -F quit if one screen
alias gadog='PAGGER="less -F -X" git log --all --decorate --oneline --graph'

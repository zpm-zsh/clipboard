#!/usr/bin/env zsh
# Standarized $0 handling, following:
# https://zdharma-continuum.github.io/Zsh-100-Commits-Club/Zsh-Plugin-Standard.html
0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if [[ $PMSPEC != *f* ]] {
  fpath+=( "${0:h}/functions" )
}

autoload -Uz open pbcopy pbpaste clip

if [[ -n "$WAYLAND_DISPLAY" ]]; then
  DEPENDENCES_ARCH+=(wl-clipboard)
  DEPENDENCES_DEBIAN+=(wl-clipboard)
else
  DEPENDENCES_ARCH+=(xclip)
  DEPENDENCES_DEBIAN+=(xclip)
fi

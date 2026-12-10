#!/usr/bin/env bash
# Prints, as a JSON array, the images (<lang> of img/<lang>/Dockerfile) to build:
# - ALL=1: every image.
# - otherwise: images with a file changed under img/<lang>/ since BASE (a git ref),
#   and, with PREV=<previous release tag>, images not published at it (new images).
set -euo pipefail
all=$(ls -d img/*/ | cut -d/ -f2)
if [[ "${ALL:-}" == 1 ]]; then
  langs=$all
else
  langs=$(git diff --name-only "$BASE"...HEAD -- img | cut -d/ -f2)
  if [[ -n "${PREV:-}" ]]; then
    for lang in $all; do
      docker buildx imagetools inspect "ghcr.io/zetaoss/runcontainers/$lang:$PREV" >/dev/null 2>&1 || langs+=$'\n'$lang
    done
  fi
fi
for lang in $langs; do [[ -f "img/$lang/Dockerfile" ]] && echo "$lang"; done | sort -u | jq -Rsc 'split("\n") | map(select(. != ""))'

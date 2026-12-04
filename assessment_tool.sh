#!/usr/bin/env bash

set -u

TOOL_NAME="AndreShield"

zenity --info --width=360 --title="$TOOL_NAME" \
       --text="$TOOL_NAME has started." \
       2>/dev/null || echo "[$TOOL_NAME] started"

sudo -v

WORKDIR="$HOME/${TOOL_NAME}_reports"
mkdir -p "$WORKDIR"

REPORT="$WORKDIR/report_$(date +%F_%H%M%S).txt"

touch "$REPORT"

log() {
    echo "$*" | tee -a "$REPORT"
}

section() {
    log ""
    log "===== $* ====="
}

log "$TOOL_NAME security report"
log "Generated : $(date)"
log "Host      : $(hostname)"
log "Run by    : $(whoami)"

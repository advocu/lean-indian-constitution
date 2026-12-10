#!/bin/bash
# usage: capbuild.sh <logfile> <timeout_s> [lake targets...]
# Runs lake build with ulimit -v 8G, LEAN_NUM_THREADS=2, nice; samples total RSS of
# this build's process tree; kills if RSS > 6 GB or time > timeout.
LOG=$1; TO=$2; shift 2
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH=$HOME/.elan/bin:$PATH
export WATCHDOG_CAPPED=1
export WATCHDOG_PID=$$
cd "$ROOT_DIR"
START=$(date +%s)
( LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-1} exec nice -n 10 setsid lake build "$@" ) > "$LOG" 2>&1 &
PID=$!
PEAK=0
while kill -0 $PID 2>/dev/null; do
  PIDS=$(pstree -p $PID 2>/dev/null | grep -o '([0-9]*)' | tr -d '()' | tr '\n' ',' | sed 's/,$//')
  [ -z "$PIDS" ] && PIDS=$PID
  RSS=$(ps -o rss= -p $PIDS 2>/dev/null | awk '{s+=$1} END {print s+0}')
  [ "$RSS" -gt "$PEAK" ] && PEAK=$RSS
  NOW=$(date +%s); EL=$((NOW-START))
  if [ "$RSS" -gt 6000000 ] || [ "$EL" -gt "$TO" ]; then
    echo "KILLED: rss_kb=$RSS elapsed=$EL" >> "$LOG"
    pkill -TERM -s $(ps -o sid= -p $PID | tr -d ' ') 2>/dev/null; sleep 2
    pkill -KILL -s $(ps -o sid= -p $PID | tr -d ' ') 2>/dev/null
    kill -9 $PID 2>/dev/null
    break
  fi
  sleep 2
done
wait $PID 2>/dev/null; RC=$?
END=$(date +%s)
echo "CAPBUILD rc=$RC elapsed_s=$((END-START)) peak_rss_kb=$PEAK" >> "$LOG"
tail -1 "$LOG"

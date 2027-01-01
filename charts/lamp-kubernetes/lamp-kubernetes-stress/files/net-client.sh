#!/bin/sh
set -u

if [ -n "${RING:-}" ]; then
  for entry in $RING; do
    case "$entry" in
      "$SOURCE="*)
        rest=${entry#*=}
        TARGET=${rest%%=*}
        TARGET_ADDR=${rest#*=}
        ;;
    esac
  done
fi

if [ -z "${TARGET_ADDR:-}" ]; then
  jq -n -c --arg source "$SOURCE" '{source: $source, ok: false, error: "no target configured for this node"}'
  exit 1
fi

measure() {
  direction=$1
  shift
  out=$(iperf3 -c "$TARGET_ADDR" -p "$PORT" -t "$DURATION" -O "$WARMUP" -P "$STREAMS" -b "$BITRATE" --connect-timeout 5000 -J "$@" 2>&1)
  if line=$(printf '%s' "$out" | jq -c \
    --arg run_id "$RUN_ID" --arg mode "$MODE" --arg source "$SOURCE" --arg target "$TARGET" \
    --arg path "$NET_PATH" --arg direction "$direction" --arg streams "$STREAMS" \
    --arg bitrate_cap "$BITRATE" --arg image "$IMAGE" \
    '{run_id: $run_id, mode: $mode, source: $source, target: $target, path: $path,
      direction: $direction, streams: ($streams | tonumber), bitrate_cap: $bitrate_cap,
      image: $image, ok: (has("error") | not), error: (.error // null),
      bits_per_second: (.end.sum_received.bits_per_second // null),
      retransmits: (.end.sum_sent.retransmits // null)}' 2>/dev/null); then
    echo "$line"
    printf '%s' "$line" | jq -e '.ok' >/dev/null
  else
    jq -n -c \
      --arg run_id "$RUN_ID" --arg mode "$MODE" --arg source "$SOURCE" --arg target "$TARGET" \
      --arg path "$NET_PATH" --arg direction "$direction" --arg raw "$out" \
      '{run_id: $run_id, mode: $mode, source: $source, target: $target, path: $path,
        direction: $direction, ok: false, error: $raw}'
    return 1
  fi
}

if [ "$MODE" = "sustained" ]; then
  trap 'exit 0' TERM INT
  while true; do
    if measure forward; then
      sleep 1
    else
      sleep "$BACKOFF"
    fi
  done
fi

failed=0
i=1
while [ "$i" -le "$REPETITIONS" ]; do
  measure forward || failed=1
  sleep 1
  measure reverse -R || failed=1
  sleep 1
  i=$((i + 1))
done
exit "$failed"

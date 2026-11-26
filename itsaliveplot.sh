#!/usr/bin/env bash

DEV=/dev/ttyUSB0

stty -F $DEV 9600 raw -echo
exec 3<>$DEV


log() {
  1>&2 echo "$@"
}
query_buffer() {
    local bytes

    while IFS= read -t 0.05 -n 1 junk <&3; do :; done
    printf '\x1B.B' >&3

    if ! IFS= read -t 1 -d $'\r' bytes <&3; then
        return 1
    fi

  available="${bytes//[^0-9]/}"  
  available="${available:-0}"
  return 0
}
buf_remaining() {
  for attempt in 1 2 3; do
    if query_buffer; then
        log 'Online'
        return 0
    fi 
    sleep 0.2
  done
  log 'Offline'
  exit 5
}

buf_remaining
echo "$available"

stdbuf -oL fold -w60 | while IFS= read -r line; do
  needed=${#line}
  while [[ $needed -gt $available ]]; do
    sleep 0.1
    buf_remaining
  done
  echo -n "$line" >&3
  ((available-=$needed))
  log "$line (buf: $available bytes avail.)"
done
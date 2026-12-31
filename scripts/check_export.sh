#!/bin/bash
# Verify a finished .mp4/.mov export on macOS using built-in tools only.
# Usage: check_export.sh <video file> [expected seconds]
# Exit: 0 = passed, 1 = failed, 2 = still being written, 3 = usage error
f="$1"; want="$2"
[ -f "$f" ] || { echo "Usage: $0 <video file> [expected seconds]" >&2; exit 3; }

if [ -e "${f}._00_" ] || lsof -- "$f" 2>/dev/null | awk 'NR>1 && $4 ~ /[0-9]+[uw]/ {w=1} END {exit !w}'; then
  echo "NOT READY: still being written or finalized"; exit 2
fi
a=$(stat -f %z "$f"); sleep 5; b=$(stat -f %z "$f")
[ "$a" = "$b" ] || { echo "NOT READY: size is still changing"; exit 2; }

fail=0
# Walk the top-level MP4 boxes: the index (moov) must exist and nothing may run past the end.
perl -e '
  open F, "<:raw", $ARGV[0] or die "cannot open: $!\n";
  $n = -s F; $o = 0;
  while ($o + 8 <= $n) {
    seek F, $o, 0; read F, $b, 16; ($s, $t) = unpack "Na4", $b;
    $s = unpack "Q>", substr($b, 8, 8) if $s == 1;
    $s = $n - $o if $s == 0;
    last if $s < 8;
    $seen{$t} = 1; $o += $s;
  }
  exit(($seen{moov} && $seen{mdat} && $o == $n) ? 0 : 1);
' "$f" && echo "OK    file structure complete" || { echo "FAIL  file is truncated or has no index"; fail=1; }

meta=$(mdimport -t -d2 "$f" 2>&1)
get() { printf '%s\n' "$meta" | sed -n "s/.*$1 = \"\{0,1\}\([0-9.]*\).*/\1/p" | head -1; }
dur=$(get kMDItemDurationSeconds); w=$(get kMDItemPixelWidth); h=$(get kMDItemPixelHeight)
echo "INFO  ${w:-?}x${h:-?}, ${dur:-?} seconds, $b bytes"
if [ -z "$dur" ]; then echo "FAIL  could not read the duration"; fail=1
elif [ -n "$want" ]; then
  if awk -v a="$dur" -v b="$want" 'BEGIN {d=a-b; if (d<0) d=-d; exit !(d<=0.5)}'; then
    echo "OK    duration matches"
  else echo "FAIL  expected $want seconds"; fail=1; fi
fi

if afinfo "$f" >/dev/null 2>&1; then echo "OK    audio track present"
else echo "FAIL  no readable audio track"; fail=1; fi

[ $fail = 0 ] && echo "PASSED. Still watch it with sound before publishing." || echo "FAILED"
exit $fail

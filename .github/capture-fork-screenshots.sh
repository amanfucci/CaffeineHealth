#!/usr/bin/env bash
set -euo pipefail
mkdir -p captures
adb install app.apk
adb shell wm size 900x1800
adb shell wm density 320
adb shell cmd uimode night no
adb shell run-as com.uc.caffeine mkdir -p files/datastore
node - <<'NODE' | adb shell -T 'run-as com.uc.caffeine sh -c "cat > files/datastore/user_settings.preferences_pb"'
const fields = [
  ["onboarding_complete", 8, 1],
  ["coach_tolerance_enabled", 8, 1],
  ["coach_tolerance_seed_mg", 24, 120],
  ["automation_enabled", 8, 1],
];
for (const [key, tag, value] of fields) {
  const name = Buffer.from(key);
  process.stdout.write(Buffer.concat([Buffer.from([10, name.length+6,10,name.length]), name, Buffer.from([18,2,tag,value])]));
}
NODE
adb shell am start -n com.uc.caffeine/.MainActivity
sleep 5

dump() {
  adb shell uiautomator dump /sdcard/capture.xml >/dev/null
  adb exec-out cat /sdcard/capture.xml > captures/last.xml
}
find_text() {
  LABEL="$1" node <<'NODE'
const xml = require("node:fs").readFileSync("captures/last.xml","utf8");
const pattern = new RegExp(process.env.LABEL, "i");
for (const [node] of xml.matchAll(/<node\b[^>]+>/g)) {
  const attr = key => node.match(new RegExp(" "+key+'="([^"]*)"'))?.[1] || "";
  const label = attr("text") || attr("content-desc");
  if (!label || !pattern.test(label)) continue;
  const [x1,y1,x2,y2] = attr("bounds").match(/\d+/g).map(Number);
  if (x1 === x2 || y1 === y2) continue;
  console.log(Math.round((x1+x2)/2),Math.round((y1+y2)/2));
  process.exit(0);
}
process.exit(1);
NODE
}
tap() {
  for attempt in 1 2 3; do
    dump
    if point=$(find_text "$1"); then
      read -r x y <<< "$point"
      adb shell input tap "$x" "$y"
      sleep 1
      return 0
    fi
    sleep 1
  done
  printf 'Label not found: %s\n' "$1" >&2
  return 1
}
capture() {
  dump
  cp captures/last.xml "captures/$1.xml"
  adb exec-out screencap -p > "captures/$1.png"
}

now=$(date +%s)
for sample in '0 Espresso 90' '2 Tea 45' '26 Coffee 95' '51 Espresso 80' '74 Tea 50' '99 Coffee 115' '120 Espresso 85'; do
  read -r hours drink dose <<< "$sample"
  adb shell am broadcast -a com.uc.caffeine.action.LOG_DRINK -p com.uc.caffeine \
    --es drink_name "$drink" --ei caffeine_mg "$dose" --el timestamp "$((now - hours * 3600 - 480))" >/dev/null
done
sleep 32
tap "Dismiss What.s New" || true
capture home
if tap 'Log caffeine and sleep feedback'; then
  capture feedback
  adb shell input keyevent BACK
fi
if tap '^Analytics$'; then
  adb shell input swipe 450 1400 450 730 450
  sleep 2
  capture analytics
fi
if tap '^Settings$' && tap '^Connections' && tap '^My Data$'; then
  capture backups
  if ! find_text '^Daily local backups$' >/dev/null; then
    adb shell input swipe 450 1400 450 745 420
    sleep 1
    capture backups
  fi
  if tap '^Backup folder$'; then
    if tap "^Documents$"; then
      capture backup-folder-picker
    fi
  fi
fi

#!/bin/sh
# A keyring failure used to abort the Linux build in native code, before Dart
# could show the recovery screen (see linux/runner/CMakeLists.txt). Needs a
# display: use xvfb-run where there is none.
set -eu

app="${1:-build/linux/x64/release/bundle/refuge}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

cat > "$work/bus.conf" <<'EOF'
<!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN"
 "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
<busconfig>
  <type>session</type>
  <keep_umask/>
  <listen>unix:tmpdir=/tmp</listen>
  <auth>EXTERNAL</auth>
  <policy context="default">
    <allow send_destination="*" eavesdrop="true"/>
    <allow eavesdrop="true"/>
    <allow own="*"/>
  </policy>
</busconfig>
EOF

code=0
HOME="$work" dbus-run-session --config-file="$work/bus.conf" -- \
  timeout 15 "$app" || code=$?
if [ "$code" -ne 124 ]; then
  echo "Refuge stopped by itself (exit code $code) on a bus without a keyring." >&2
  exit 1
fi

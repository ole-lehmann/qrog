#!/usr/bin/env bash
# Local CI: runs the checks a hosted pipeline would, with no hosted runner or billing.
#   scripts/check.sh          full check (typecheck, tests, python, json, hygiene)
#   scripts/check.sh --fast   skip the test suites
# Wired to `git push` by `pnpm hooks:install` (see .githooks/pre-push).
set -u
cd "$(dirname "$0")/.."

fast=0
[ "${1:-}" = "--fast" ] && fast=1

failed=()
step() {
  local name="$1"; shift
  printf '\n== %s\n' "$name"
  if "$@"; then echo "ok: $name"; else echo "FAILED: $name"; failed+=("$name"); fi
}

typecheck() { npx tsc --noEmit; }

unit_tests() {
  node --import tsx --test tests/providers/*.test.ts tests/personalization/*.test.ts tests/wiki/*.test.ts
}

# These spawn the embedded Feynman engine, which must be built first. Never skip silently.
research_tests() {
  if [ ! -f engines/feynman/dist/vault/index.js ]; then
    echo "SKIPPED: engines/feynman is not built (engines/feynman/dist missing); research tests did not run"
    return 0
  fi
  node --test tests/research/*.test.mjs
}

python_compile() {
  local f rc=0
  for f in $(git ls-files 'engines/web_acquisition/*.py' engines/jev_run.py); do
    python3 -I -m py_compile "$f" || rc=1
  done
  return $rc
}

json_valid() {
  local f rc=0
  for f in config.json package.json tsconfig.json $(git ls-files 'src/adapters/schemas/*.json'); do
    node -e "JSON.parse(require('fs').readFileSync(process.argv[1],'utf8'))" "$f" || { echo "invalid JSON: $f"; rc=1; }
  done
  return $rc
}

# Secrets, private hosts and home paths must not be committed (see CLAUDE.md secrets policy).
hygiene() {
  local hits
  hits=$(git grep -nIE 'ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|BEGIN (RSA|OPENSSH|EC) PRIVATE KEY|phrogvps|/home/[a-z][a-z0-9_-]*/' -- \
    . ':(exclude)engines/feynman' ':(exclude)engines/zlibrary-mcp' ':(exclude)engines/aliexpress-scraper' \
    ':(exclude)engines/secondhand-mcp' ':(exclude)bench/fixtures' ':(exclude)pnpm-lock.yaml' \
    ':(exclude)scripts/check.sh' ':(exclude)docs' ':(exclude)deploy' 2>/dev/null || true)
  if [ -n "$hits" ]; then echo "$hits" | cut -c1-160; return 1; fi
  if git ls-files | grep -E '(\.bak|\.orig|\.pyc)$|__pycache__|\.env$'; then return 1; fi
  return 0
}

step "typecheck (tsc --noEmit)" typecheck
step "python compile (engines/web_acquisition)" python_compile
step "json validity" json_valid
step "hygiene (secrets, private hosts, backup files)" hygiene
if [ "$fast" -eq 0 ]; then
  step "unit tests (providers, personalization, wiki)" unit_tests
  step "research tests (needs built Feynman)" research_tests
fi

printf '\n'
if [ "${#failed[@]}" -gt 0 ]; then
  echo "check FAILED: ${failed[*]}"
  exit 1
fi
echo "check passed"

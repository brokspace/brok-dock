#!/usr/bin/env bash
# What CI checks: the skills are well formed, brok installs them and, when dock is
# on PATH, the JSON the skills read still has the fields they name. Needs brok on PATH.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "error: $*" >&2; exit 1; }

for dir in "$root"/skills/*/; do
  name="$(basename "$dir")"
  head="$(sed -n '2,/^---$/p' "$dir/SKILL.md")"
  grep -qx "name: $name" <<<"$head" || fail "$name: the frontmatter name must match the folder"
  grep -q '^description: .' <<<"$head" || fail "$name: no description"
  grep -qx 'disable-model-invocation: true' <<<"$head" || fail "$name: it starts only when asked"
  [ -f "$dir/agents/openai.yaml" ] || fail "$name: no agents/openai.yaml"
  [ "$(wc -c <"$dir/SKILL.md")" -lt 4000 ] || fail "$name: keep it short (under 4000 bytes)"
done

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export BROK_CONFIG_DIR="$work/config" BROK_MODELS_DIR="$work/models" BROKSPACE_HOME="$work/home" NO_COLOR=1
mkdir "$work/workspace" && cd "$work/workspace"
brok init --yes --isolated --skip-model --no-agent --no-llm --no-integrations >/dev/null
brok shard install "$root" --yes >/dev/null
skills="$(brok skill list)"
for dir in "$root"/skills/*/; do
  grep -q "$(basename "$dir") .*shard:brok-dock" <<<"$skills" || fail "brok does not list $(basename "$dir")"
done

if command -v dock >/dev/null; then
  mkdir "$work/sample" && cd "$work/sample"
  echo '{"name":"x","dependencies":{"pg":"8"}}' > package.json
  echo 'DATABASE_URL=postgres://u:p@localhost:5432/shop' > .env
  json="$(dock detect . --json)"
  for field in '"detections"' '"confidence"' '"evidence"' '"plan"' '"selected"'; do
    grep -q "$field" <<<"$json" || fail "dock detect --json has no $field: update the skills"
  done
  [ ! -e .dock ] || fail "dock detect wrote .dock/: dock-detect says it writes nothing"
fi
echo "ok"

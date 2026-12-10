#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.."
umask 077
stamp=$(date -u +%Y%m%dT%H%M%SZ)
out="evidence/$stamp"
mkdir -p "$out"
status="$out/status.tsv"
printf 'check\texit_code\n' > "$status"
run() {
  local name="$1"; shift
  "$@" > "$out/$name.txt" 2>&1
  local rc=$?
  printf '%s\t%s\n' "$name" "$rc" >> "$status"
}
run python-version python3 --version
run git-commit git rev-parse HEAD
run generate-first python3 generate_tickets.py
run hashes-first sha256sum output/tickets.csv output/data_quality.csv
run validate python3 scripts/validate.py
run generate-second python3 generate_tickets.py
run hashes-second sha256sum output/tickets.csv output/data_quality.csv
run reproducibility diff "$out/hashes-first.txt" "$out/hashes-second.txt"
if [[ -x .venv/bin/python ]]; then
  run dependencies .venv/bin/python -m pip freeze
  run audit .venv/bin/python -m pip_audit
else
  printf 'dependencies\tSKIPPED\naudit\tSKIPPED\n' >> "$status"
fi
run nodes kubectl get nodes
run ready kubectl wait --for=condition=Ready nodes --all --timeout=30s
run pods kubectl get pods -A
run services kubectl get services -A
run rbac kubectl auth can-i get secrets
if [[ -n "${COURSE_NAMESPACE:-}" ]]; then
  run limits kubectl -n "$COURSE_NAMESPACE" get pods -o 'custom-columns=NAME:.metadata.name,CPU_LIMIT:.spec.containers[*].resources.limits.cpu,MEM_LIMIT:.spec.containers[*].resources.limits.memory'
fi
if [[ -n "${WEB_URL:-}" ]]; then
  run web curl -fsS --max-time 10 -o /dev/null -w '%{http_code}\n' "$WEB_URL"
else
  printf 'web\tSKIPPED\n' >> "$status"
fi
if [[ -n "${PROMETHEUS_URL:-}" ]]; then
  run prometheus curl -fsS --max-time 10 --get --data-urlencode 'query=up' "${PROMETHEUS_URL%/}/api/v1/query"
else
  printf 'prometheus\tSKIPPED\n' >> "$status"
fi
if [[ -n "${PGDATABASE:-}" ]]; then
  run database psql -X -w -v ON_ERROR_STOP=1 -Atc 'SELECT 1;'
else
  printf 'database\tSKIPPED\n' >> "$status"
fi
cat "$status"
printf 'Evidence saved to %s. Review outputs before publishing; exit codes alone do not prove all controls.\n' "$out"

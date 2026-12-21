#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

failures=0

section() {
  printf '\n%s\n' "$1"
}

fail() {
  printf '✗ %s\n' "$1"
  failures=$((failures + 1))
}

pass() {
  printf '✓ %s\n' "$1"
}

section "Validating personal eval scenarios"

if ! command -v ruby >/dev/null 2>&1; then
  printf '✗ ruby is required to validate evals\n'
  exit 1
fi

if [[ ! -d personal-evals ]]; then
  printf '✗ personal-evals/ directory is missing\n'
  exit 1
fi
pass "personal-evals/ directory exists"

while IFS= read -r scenario_dir; do
  relative_dir="${scenario_dir#./}"

  if [[ ! -f "$scenario_dir/task.md" && ! -f "$scenario_dir/criteria.json" && ! -f "$scenario_dir/metadata.json" ]]; then
    continue
  fi

  [[ -f "$scenario_dir/task.md" ]] || fail "$relative_dir is missing task.md"
  [[ -f "$scenario_dir/criteria.json" ]] || fail "$relative_dir is missing criteria.json"
  [[ -f "$scenario_dir/metadata.json" ]] || fail "$relative_dir is missing metadata.json"

  if [[ -f "$scenario_dir/criteria.json" ]]; then
    ruby -rjson -e '
      data = JSON.parse(File.read(ARGV.fetch(0)))
      if data.key?("dimensions")
        dimensions = data.fetch("dimensions")
        total = dimensions.sum { |item| item.fetch("max_score") }
        abort "criteria total must be 100, got #{total}" unless total == 100
      else
        abort "missing weighted_checklist type" unless data["type"] == "weighted_checklist"
        checklist = data.fetch("checklist")
        total = checklist.sum { |item| item.fetch("max_score") }
        abort "criteria total must be 100, got #{total}" unless total == 100
      end
    ' "$scenario_dir/criteria.json" \
      && pass "$relative_dir criteria.json is valid" \
      || fail "$relative_dir criteria.json failed validation"
  fi

  if [[ -f "$scenario_dir/metadata.json" ]]; then
    ruby -rjson -e '
      root = ARGV.fetch(0)
      scenario_dir = ARGV.fetch(1)
      data = JSON.parse(File.read(File.join(scenario_dir, "metadata.json")))

      # Enforce personal-evals/schema.json (the subset it uses) so the two cannot drift.
      schema = JSON.parse(File.read(File.join(root, "personal-evals", "schema.json")))
      props = schema.fetch("properties")
      missing = schema.fetch("required").reject { |key| data.key?(key) }
      abort "missing required keys: #{missing.join(", ")}" unless missing.empty?
      if schema["additionalProperties"] == false
        extra = data.keys - props.keys
        abort "unknown keys: #{extra.join(", ")}" unless extra.empty?
      end
      types = { "string" => String, "boolean" => [TrueClass, FalseClass] }
      data.each do |key, value|
        rule = props.fetch(key)
        abort "#{key} must be a #{rule["type"]}" unless Array(types.fetch(rule["type"])).any? { |t| value.is_a?(t) }
        abort "#{key} must be one of #{rule["enum"].join(", ")}" if rule["enum"] && !rule["enum"].include?(value)
        abort "#{key} must match #{rule["pattern"]}" if rule["pattern"] && value !~ Regexp.new(rule["pattern"])
      end

      abort "id must match directory name" unless data.fetch("id") == File.basename(scenario_dir)

      target_name = data.fetch("target_name")
      matches =
        if data.fetch("target_type") == "persona"
          [File.join(root, "skills", "personas", target_name, "SKILL.md")].select { |f| File.file?(f) }
        else
          Dir[File.join(root, "skills", "**", target_name, "SKILL.md")]
        end

      abort "target SKILL.md not found for #{target_name}" if matches.empty?
      abort "target #{target_name} matches #{matches.size} skills: #{matches.join(", ")}" if matches.size > 1
    ' "$ROOT_DIR" "$scenario_dir" \
      && pass "$relative_dir metadata.json is valid" \
      || fail "$relative_dir metadata.json failed validation"
  fi
done < <(find personal-evals -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)

if [[ "$failures" -gt 0 ]]; then
  printf '\nFailed: %d\n' "$failures"
  exit 1
fi

printf '\nAll eval validations passed.\n'

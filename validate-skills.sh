#!/usr/bin/env bash
# Validate all skills against the Agent Skills specification
# Usage: bash validate-skills.sh

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

SKILLS_DIR="skills"
ERRORS=0
WARNINGS=0
PASSED=0

echo "Validating skills in ${SKILLS_DIR}/..."
echo "---"

for skill_dir in "${SKILLS_DIR}"/*/; do
  skill_name=$(basename "$skill_dir")
  skill_file="${skill_dir}SKILL.md"

  # Check SKILL.md exists
  if [ ! -f "$skill_file" ]; then
    echo -e "${RED}✗ ${skill_name}: SKILL.md not found${NC}"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Extract frontmatter
  frontmatter=$(sed -n '/^---$/,/^---$/p' "$skill_file")

  # Check name field exists
  name=$(echo "$frontmatter" | grep -E "^name:" | sed 's/^name:[[:space:]]*//' | tr -d '"' || true)
  if [ -z "$name" ]; then
    echo -e "${RED}✗ ${skill_name}: missing 'name' field in frontmatter${NC}"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Check name matches directory
  if [ "$name" != "$skill_name" ]; then
    echo -e "${RED}✗ ${skill_name}: name '${name}' does not match directory name '${skill_name}'${NC}"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Check name format (lowercase, hyphens, 1-64 chars)
  if ! echo "$name" | grep -qE '^[a-z0-9][a-z0-9-]{0,63}$'; then
    echo -e "${RED}✗ ${skill_name}: name must be lowercase alphanumeric with hyphens, 1-64 chars${NC}"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Check description field exists
  description=$(echo "$frontmatter" | grep -E "^description:" | sed 's/^description:[[:space:]]*//' | tr -d '"' || true)
  if [ -z "$description" ]; then
    echo -e "${RED}✗ ${skill_name}: missing 'description' field in frontmatter${NC}"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Check description length (1-1024 chars)
  desc_len=${#description}
  if [ "$desc_len" -gt 1024 ]; then
    echo -e "${RED}✗ ${skill_name}: description exceeds 1024 characters (${desc_len})${NC}"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Check line count (warn if over 500)
  line_count=$(wc -l < "$skill_file")
  if [ "$line_count" -gt 500 ]; then
    echo -e "${YELLOW}⚠ ${skill_name}: SKILL.md has ${line_count} lines (recommended: under 500)${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi

  # Check description has trigger language
  if ! echo "$description" | grep -qiE "when|use|trigger"; then
    echo -e "${YELLOW}⚠ ${skill_name}: description lacks trigger phrases (e.g., 'Use when...')${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi

  echo -e "${GREEN}✓ ${skill_name} (${line_count} lines)${NC}"
  PASSED=$((PASSED + 1))
done

echo "---"
echo "Results: ${PASSED} passed, ${WARNINGS} warnings, ${ERRORS} errors"

if [ "$ERRORS" -gt 0 ]; then
  exit 1
fi

echo -e "${GREEN}All skills valid!${NC}"
exit 0

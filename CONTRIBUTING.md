# Contributing to SEO Blog Generator

Thanks for your interest in improving this skill pack! Here's how to contribute.

## Ways to Contribute

1. **Suggest a new skill** — Open an issue with the "skill request" label
2. **Improve an existing skill** — Submit a PR with better prompts or structure
3. **Fix a bug** — If a skill generates incorrect output, report it or fix it
4. **Add examples** — Add more sample outputs to `examples/`

## Adding a New Skill

1. Create a directory under `skills/` with a lowercase, hyphenated name
2. Add a `SKILL.md` file with the required format:

```markdown
---
name: your-skill-name
description: Clear description of what this skill does and when to use it. Include trigger phrases.
---

# Skill Title

Instructions for the agent...
```

### Skill Requirements

- **Directory name**: lowercase, hyphens only (e.g., `blog-research`)
- **`name` field**: must match directory name exactly
- **`description` field**: 1-1024 characters, include trigger phrases (e.g., "Use when user asks to...")
- **SKILL.md**: keep under 500 lines
- Move detailed references to a `references/` subdirectory if needed

## Submitting a Pull Request

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/skill-name`
3. Make your changes
4. Run validation: `bash validate-skills.sh`
5. Commit with a clear message: `git commit -m "Add: new-skill-name skill"`
6. Push and open a PR

## Quality Checklist

Before submitting, verify:

- [ ] `name` field matches directory name
- [ ] `description` is clear and includes trigger phrases
- [ ] Instructions are actionable and step-by-step
- [ ] No sensitive credentials or API keys included
- [ ] SKILL.md is under 500 lines
- [ ] `bash validate-skills.sh` passes with no errors

## Code of Conduct

Be respectful, constructive, and helpful. We're all here to make better content tools.

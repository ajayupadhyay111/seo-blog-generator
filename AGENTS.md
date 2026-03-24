# Agent Instructions

This repository contains Agent Skills following the [Agent Skills specification](https://agentskills.io/specification.md).

## Repository Structure

```
skills/           — Agent skills (each with SKILL.md)
examples/         — Sample output from the skills
```

## Skills

| Skill | Purpose | Trigger |
|-------|---------|---------|
| `blog` | Write SEO-optimized blog posts | When user asks to write a blog, create content, or generate articles |
| `blog-research` | Keyword research and topic suggestions | When user wants to find what to write about or needs keyword research |

## Skill Requirements

Each skill directory contains a `SKILL.md` with:
- **YAML frontmatter**: `name` (matches directory name) and `description` (includes trigger phrases)
- **Instructions**: Step-by-step process the agent follows
- Keep `SKILL.md` under 500 lines (move details to `references/` if needed)

## Writing Standards

- Use direct, instructional tone
- Structure with H2/H3 headers and bullet points
- Bold key terms on first use
- Include code blocks for examples
- Clarity over cleverness

## Recommended Workflow

1. Run `/blog-research [niche]` to find high-ranking keyword opportunities
2. Pick a topic from the suggestions
3. Run `/blog [topic]` to generate the optimized blog post
4. Review, adjust, and publish

## Compatibility

These skills work with any AI coding agent that supports the Agent Skills specification:
- Claude Code
- Cursor
- Windsurf
- Gemini CLI
- Any agent supporting `.agents/skills/` or `.claude/commands/`

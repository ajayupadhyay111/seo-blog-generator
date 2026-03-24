# SEO Blog Generator — Claude Code Instructions

This repository contains 2 skills for generating SEO-optimized blog posts.

## Skills

- `/blog [topic]` — Write a fully SEO/AEO/GEO optimized blog post
- `/blog-research [niche]` — Keyword research and topic suggestions ranked by ranking potential

## Workflow

1. Use `/blog-research` first to find high-ranking keyword opportunities
2. Pick a topic from the ranked suggestions
3. Use `/blog` to generate the optimized blog post

## Skill Locations

- `skills/blog/SKILL.md` — Blog writing skill
- `skills/blog-research/SKILL.md` — Keyword research skill
- `examples/sample-output.md` — Example of generated output

## Validation

Run `bash validate-skills.sh` to verify all skills pass the Agent Skills specification checks.

# SEO Blog Generator

AI coding agent skills that generate fully optimized blog posts with **SEO + AEO + GEO + Programmatic SEO + Off-page SEO** — all from a single command.

Stop guessing keywords. Stop writing blogs that don't rank. This skill handles the entire workflow: **keyword research → topic suggestion → blog writing** with every SEO best practice baked in.

## The Problem

You write a blog post. You spend hours on it. You publish it. **Nobody reads it.**

Why? Because:
- You picked a topic nobody searches for
- Your blog doesn't show up on Google (no SEO)
- AI search engines (ChatGPT, Perplexity, Gemini) don't cite your content (no GEO)
- Your blog never appears in featured snippets (no AEO)
- There's no structure for search engines to understand your content (no programmatic SEO)

Writing great content is not enough. **Content that ranks is content that's engineered to rank.**

## What You Get

| Without This Skill | With This Skill |
|-------------------|----------------|
| Pick random topics and hope they rank | Keyword research tells you exactly what to write |
| Write blogs that only your friends read | Blogs optimized for Google, ChatGPT, Perplexity, Gemini |
| No idea which keywords to target | Primary, secondary, and long-tail keywords identified |
| Miss featured snippets and rich results | FAQ sections, TL;DR, tables trigger rich snippets automatically |
| Content invisible to AI search engines | "According to [Source]" patterns and cited stats get picked up by AI |
| Inconsistent blog quality | Same proven structure every time — no SEO knowledge needed |
| Hours spent on SEO research | One command does keyword research, another writes the blog |

### Who Is This For?

- **Developers** who have a blog but get zero traffic
- **Freelancers & agencies** who write content for clients
- **Startup founders** who need organic traffic but can't afford an SEO team
- **Technical writers** who want their content to actually rank
- **Digital marketers** who want AI-assisted content that follows every SEO rule
- **Anyone** who writes blogs and wants them to be found — on Google and AI search engines

## Installation

```bash
# Install both skills
npx skills add https://github.com/ajayupadhyay111/seo-blog-generator

# Install only the blog writer
npx skills add https://github.com/ajayupadhyay111/seo-blog-generator --skill blog

# Install only keyword research
npx skills add https://github.com/ajayupadhyay111/seo-blog-generator --skill blog-research
```

Works with **Claude Code**, **Cursor**, **Gemini CLI**, and other AI coding agents.

## Skills Included

| Skill | Command | Purpose |
|-------|---------|---------|
| `blog` | `/blog [topic]` | Write a fully SEO-optimized blog post |
| `blog-research` | `/blog-research [niche]` | Keyword research + blog topic suggestions ranked by ranking potential |

## Usage

### Recommended: Research first, then write

```bash
# Step 1: Find the best topic to write about
> /blog-research digital marketing for small businesses in Dubai

# Claude suggests 5+ topics ranked by ranking potential
# Pick one, then:

# Step 2: Write the blog
> /blog digital marketing strategies for small businesses in Dubai 2026
```

### Quick write (if you already know your topic)

```bash
> /blog web application security best practices
> /blog how to build REST APIs with Node.js
> /blog system design fundamentals for beginners
```

### Geo-targeted blogs (for regional businesses)

```bash
> /blog-research SEO services in Bahrain
> /blog best SEO agency in Bahrain for small businesses
```

## What `/blog-research` Does

1. Searches for high-volume, low-competition keywords in your niche
2. Analyzes competitor content gaps
3. Finds "People Also Ask" question keywords
4. Supports geo-targeted research (e.g., "digital marketing in Dubai")
5. Suggests 5+ blog topics ranked by realistic ranking potential
6. Provides primary, secondary, and long-tail keywords for each topic

## What `/blog` Does

1. Confirms keyword plan with you before writing
2. Auto-detects your project's blog directory and frontmatter format
3. Generates a 1500-2500 word blog post with:
   - TL;DR summary (AI engines extract this)
   - 3+ comparison tables
   - Code examples with syntax highlighting
   - 5+ statistics with source citations
   - FAQ section (4+ questions — triggers rich snippets)
   - Resource links to authoritative sources
4. Adds internal links to your existing blog posts
5. Runs an SEO checklist before saving

## 5 Types of SEO Optimization

Every blog generated covers all five:

| Type | What It Covers | How |
|------|---------------|-----|
| **SEO** | Google ranking | Keywords in title/headings, meta description, heading hierarchy, internal links |
| **AEO** | Answer Engine Optimization | TL;DR section, FAQ, direct definitions, concise answers for featured snippets |
| **GEO** | Generative Engine Optimization | Cited statistics, "According to [Source]" patterns for AI search (ChatGPT, Perplexity, Gemini) |
| **Programmatic SEO** | Scalable content structure | Consistent frontmatter, tags, structured format, slug patterns |
| **Off-page SEO** | Linkability & shareability | Tables, comparisons, quotable stats, resource links to authority sites |

## Blog Structure

Every blog follows this proven structure:

```
1. TL;DR (AEO — AI engines extract this)
2. Introduction with definition (featured snippet bait)
3. Core Sections with tables, code, stats (3-5 H2 sections)
4. Practical Guide / How-to Steps
5. Trade-offs / Comparisons (honest, E-E-A-T signals)
6. FAQ Section (4-5 questions — triggers rich snippets)
7. Resources (5-6 authoritative links — GEO signals)
```

## Works With Any Project

The skill auto-detects:
- Blog directory (`content/blogs/`, `src/content/`, `blog/`, `posts/`)
- Frontmatter format (matches your existing blog files)
- Existing blogs (for internal linking)

## File Structure

```
seo-blog-generator/
├── README.md
├── skills/
│   ├── blog/
│   │   └── SKILL.md          ← /blog command
│   └── blog-research/
│       └── SKILL.md          ← /blog-research command
└── examples/
    └── sample-output.md      ← Example of a generated blog
```

## Before vs After

**Before (typical developer blog workflow):**
```
1. Think of a random topic
2. Write 800 words
3. Publish
4. Get 12 views (8 are you refreshing the page)
5. Give up on blogging
```

**After (with this skill):**
```
1. /blog-research [your niche]        → find what people actually search for
2. Pick a topic with high ranking chance
3. /blog [topic]                       → get a 2000-word SEO-optimized post
4. Review and publish
5. Watch organic traffic grow
```

## Contributing

Found a way to improve the prompts? PRs welcome.

## License

MIT

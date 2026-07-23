---
name: meme
description: >
  Create a meme via the Imgflip API: find fitting
  templates, propose captions, render the image. Use when you want/need to or are asked to create a meme.
---

# Meme

Package an idea as a meme using Imgflip's template library. Memes punch at ideas and tech, never at people or employers.

## Credentials

All API calls go through [`scripts/imgflip.sh`](scripts/imgflip.sh) (path relative to this skill's directory):

```bash
scripts/imgflip.sh <endpoint> [curl args...]
# e.g. scripts/imgflip.sh caption_image --data-urlencode "template_id=..." --data-urlencode "boxes[0][text]=..."
```

It injects the credentials from the macOS Keychain (generic password item, service `imgflip`, username in the account field) so they never appear in commands, output, or logs. If the script reports the Keychain item missing, tell the user to add it with `security add-generic-password -s imgflip -a <username> -w` and stop — don't hunt for credentials.

## API

Full endpoint docs (params, response shapes, pricing) live in `references/` — read the file before first use of an endpoint in a session.

- [`get_memes`](references/get_memes.md) — the 100 templates most captioned in the last 30 days. Use first to find trending memes; research the meaning of memes you don't know.
- [`search_memes`](references/search_memes.md) — search the full template database (premium: 200/month included, then $0.005 each). Search deliberately: a few well-chosen queries per meme, not exploratory spam. Prefer the cached template list when it already fits.
- [`caption_image`](references/caption_image.md) — render a captioned template. Only pass `no_watermark=1` once the user chose a final meme. Use `no_watermark=0` for trying out different captions (100 watermark removals per month included, then $0.01 each).
- [`caption_gif`](references/caption_gif.md) — animated templates, only if the user explicitly wants a GIF meme (50/month included).
- Never call `automeme` or `ai_meme`: we write our own captions, and they burn per-call budget for worse output.

## Workflow

1. **Understand the idea.** Do research if it's something new/unknown/uncertain to gather necessary context. Ask the user for more context if after research it's still unclear or ambiguous.
2. **Find templates.** Read `data/meme-templates.json`; if missing or older than ~7 days, refresh it: `scripts/imgflip.sh get_memes > data/meme-templates.json` (the ~100 most popular templates: id, name, box_count). Pick up to 2-3 whose *structure* fits the idea's shape (comparison → Drake/Distracted Boyfriend; escalation → Expanding Brain; struggle → This Is Fine…). Think about what relationship the template encodes, not just its popularity.
   - Cached list doesn't fit the idea (niche or current-events template)? Use `search_memes` with 1–3 targeted queries. Add winners to `data/meme-templates.json` so the search isn't repeated next time.
   - Still nothing? Present 1-3 additional queries to the user and ask if you can continue querying potentially burning through included queries or incurring $0.005 per additional query. Repeat until you found fitting memes, or the user wants to stop
3. **Propose.** For each candidate: Use `caption_image` to render the image with text. Punchy, minimal words — the caption should work at feed-scroll speed. Return the image URLs for the user to review.
4. **Final render.** Render the image the user has chosen via `caption_image` with `no_watermark=1` and return the URL.

## Notes
- If an endpoint behaves differently from its `references/` doc (params, limits, response shape), flag it to the user so they can trigger a session to update this skill.

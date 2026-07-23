# LinkedIn Content Engine

Turns regular and ad-hoc sessions into scheduled LinkedIn content, and learns from what performed. Built in public: this repo is publicly visible.

## Hard rules

- **Human in the loop, always.** Never publish or schedule a post without Peter's explicit approval of the final text. Drafting and updating unscheduled Typefully drafts is fine. Never push to this repository without Peter's explicit approval.
- **No LinkedIn automation.** We adhere to LinkedIn's terms. Peter downloads the analytics export manually. The only write path to LinkedIn is the official Typefully API.
- **No credentials in the repo.** Typefully key lives in `~/.config/typefully/`, Imgflip credentials in the macOS Keychain (read only by the meme skill's helper script).
- **Own data only.** Stats and learnings cover Peter's posts exclusively — never scraped data about other people's content.

## Source of truth

Typefully holds all content: ideas, drafts, scheduled and published posts.

This repo holds only what Typefully can't: `learnings.md`, `data/stats.jsonl`, skills, brand assets.

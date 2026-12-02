# Design notes

This profile follows a reference layout Sam chose: banner, About Me (code block,
quote and illustration side by side), Connect With Me badges, Tech Stack icons
and badges, GitHub Analytics cards and GitHub Trophies.

## Exceptions to the global design rules

Sam asked for this layout, so these rules from `~/.claude/CLAUDE.md` are set
aside here on purpose: emoji in headings (26), coloured badges and icon rows
(5, 24), a code block as decoration (20), stats and trophy widgets, an italic
quote (29) and an all-caps name in the banner (30).

## How the cards stay working

The README never links to a card service directly. `scripts/update-cards.sh`
saves a copy of every card into `assets/cards`, and
`.github/workflows/refresh-cards.yml` runs it every day at 06:47 IST. If a
service is down, the last good copy stays, so the profile never shows a broken
image.

| Card | Service |
|------|---------|
| Stats, top languages | GitHub Stats Extended (github-stats-extended.vercel.app) |
| Streak | streak-stats.demolab.com |
| Profile details, languages by repo and by commit, stats, commits by hour | github-profile-summary-cards.vercel.app |
| Trophies | github-profile-trophy mirrors, tried in order |
| Tech Stack icons | skillicons.dev |

Themes: `tokyonight` for the cards, `radical` for the trophies.

## Images

`assets/banner.jpg` is Sam's photo from the Gastech 2026 Future Leaders
programme, mirrored at Sam's request and framed from head to badge. The two
people to the right of Sam get a gradual, depth-of-field style blur (stronger
further from Sam) with light darkening, so Sam stands out, and the name and
tagline (Poppins Bold) sit over that blurred area. `assets/about.jpg` is an original
illustration generated with Higgsfield (Nano Banana 2) for this profile.

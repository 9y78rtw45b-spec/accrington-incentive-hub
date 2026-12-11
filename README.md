# Accrington Incentive Hub (hosted web version)

A single-page team incentive hub for Screwfix Accrington: current incentive
overview, sales entry, leaderboard, sales history, past incentives, team
list, management, expectations and a bunny race. Plain HTML/CSS/JS, no
build step. Data lives in Supabase; the page is hosted on GitHub Pages.
Anyone with the link can view it and enter sales (no login) — only first
names and sales counts are stored.

## Files

- `index.html` — the whole app.
- `config.js` — your Supabase project URL and anon key go here.
- `schema.sql` — run once in Supabase to create the tables and seed the team.

## Setup (one time, ~10 minutes)

1. **Create a Supabase project** (free tier is plenty):
   https://supabase.com → New project. Pick a name and a database password
   (save the password somewhere safe; you won't need it day to day).
2. **Create the tables:** in the Supabase dashboard go to **SQL Editor →
   New query**, paste the whole of `schema.sql`, and click **Run**.
   This creates the tables, seeds the 16 colleagues, and sets the access
   policies.
3. **Add your keys:** Project Settings → API. Copy the **Project URL** and
   the **anon public** key into `config.js` (comments in the file show
   where). Never use the `service_role` key in the page.
4. **Put it on GitHub Pages:** create a repo (e.g. `accrington-incentive-hub`),
   upload `index.html`, `config.js` (and this README/schema if you like),
   then repo **Settings → Pages → Deploy from a branch → main / (root)**.
   Your link will be `https://<your-username>.github.io/accrington-incentive-hub/`.
5. **Share the link** with the team — paste it into your Teams channel.
   If your channel allows website tabs, it can also be added as a tab.

## Using it

- **Management** — create/edit the current incentive (title, dates, target,
  daily target, prize, description). "End & archive" closes it and moves it
  to Past incentives with the final total and winner.
- **Overview** — progress, sales today/to go, and a quick "Who made the
  sale?" tracker.
- **Sales entry** — log sales for any colleague, quantity and date.
- **Leaderboard / Bunny Race** — standings update from the same data.
- **Our team** — add/remove colleagues. Removing someone also removes
  their sales entries.
- **Expectations** — editable store expectations text.

## Notes

- Free tiers: GitHub Pages and Supabase free plans cover this easily.
  Supabase free projects pause after a week with no activity — opening the
  page (or the Supabase dashboard) wakes it; if the hub is used most days
  this won't bite.
- Security: the link is the only protection. Anyone with it can enter or
  delete sales. Don't put anything sensitive in the app.

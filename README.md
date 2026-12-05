# Stash — phone app setup (≈20 minutes, free)

The app is a web app you install on your phone's home screen (full-screen, its own icon).
Your data lives in a free Supabase database, protected by your login.

## Files

| File | What it is |
|---|---|
| `index.html` | The app |
| `config.js` | Where you paste your Supabase URL and key (step 1.4) |
| `schema.sql` | Creates the database table and privacy rules (step 1.3) |
| `manifest.webmanifest`, `sw.js`, `icons/` | Make it installable as an app |

## 1. Create the free database (Supabase)

1. Go to **supabase.com** and sign up (GitHub login works).
2. **New project**: give it a name (e.g. `my-money`), set a database password (save it somewhere), and pick a region in Europe.
3. When it's ready, open **SQL Editor → New query**, paste everything from `schema.sql` and press **Run**.
   - If the last line says the table is "already member of publication", that's fine.
4. Open **Project Settings → API** (in some versions it's under **Data API** / **API Keys**) and copy:
   - **Project URL** → paste into `config.js` as `SUPABASE_URL`
   - **anon public** key → paste into `config.js` as `SUPABASE_ANON_KEY`
   - ⚠️ Never use the `service_role` / secret key in the app.
5. Optional but easier: **Authentication → Sign In / Providers → Email** → turn off **Confirm email**, so you can sign in straight after creating your account. If you leave it on, you'll get a confirmation email first.

> Menu names in Supabase change from time to time — if one isn't where it says here, search their docs for the same words.

## 2. Put the app online (GitHub Pages, free)

1. On **github.com** create a new repository (e.g. `my-money`).
2. **Add file → Upload files** → drag in everything from this folder (including the `icons` folder) → **Commit**.
3. **Settings → Pages** → Source: **Deploy from a branch** → Branch: `main`, folder `/ (root)` → **Save**.
4. After a minute or two your app is at `https://<your-username>.github.io/my-money/`.

Notes:
- As far as I know, free GitHub accounts can only use Pages with a **public** repository. That's OK here: the anon key is designed to be public, and your data is protected by the login + the rules in `schema.sql`. Don't put anything else secret in the repo.
- Alternatives that also work: Netlify or Vercel (drag-and-drop the folder).

## 3. Install it on your phone

- **iPhone (Safari):** open the link → **Share** button → **Add to Home Screen**.
- **Android (Chrome):** open the link → **⋮ menu** → **Install app** / **Add to Home screen**.

Open **Stash** from the new icon → **Create account** (your email + a password) → then **Sign in**.
Start in **Accounts**: add your accounts with today's balances, then your fixed expenses.

## Good to know

- **Needs internet to save.** The app opens offline, but entries only save when you're online.
- **Free tier:** Supabase may pause a free project after a period with no use (around a week, last I knew — check their pricing page). If that happens, open the Supabase dashboard and press **Restore**; your data stays.
- **Updates:** when I change the app, you only replace `index.html` (and `sw.js` if I say so) in the GitHub repo. Your data isn't touched.
- **Backups:** in Supabase → Table Editor → `docs` → you can export to CSV any time.

# Little Discoveries (0–6 Years) — $0/Month Public Launch Guide

Your entire platform is ready to publish globally as a **100% free, privacy-first, installable Offline Progressive Web App (PWA)** using just these **4 static files**:

- `index.html` — Complete 420-activity Montessori & DIY platform (0–6 years, 26 Skill Ladders, 26 Parent Guides, 18 Socratic Mini-Conundrums & Daily Excellence Routine, Multi-Child Profiles, Progress Card, Seasonal Guide Builder, IndexedDB photo storage)
- `manifest.json` — Mobile/tablet Home-Screen PWA manifest
- `sw.js` — Offline-first Service Worker (works on airplanes & tablets with zero Wi-Fi)
- `icon.svg` — Crisp scalable app icon

---

## Option A: Cloudflare Pages (Recommended — $0/mo, Unlimited Bandwidth)

1. Go to **github.com** → create a free repository (e.g., `little-discoveries`).
2. Upload the 4 files (`index.html`, `manifest.json`, `sw.js`, `icon.svg`) into the root of the repository.
3. Go to **dash.cloudflare.com** → **Workers & Pages** → **Create** → **Pages** → **Connect to Git**.
4. Select your `little-discoveries` repo:
   - **Framework preset:** `None`
   - **Build command:** *(leave blank)*
   - **Build output directory:** `/`
5. Click **Save and Deploy**.
6. Your live HTTPS URL (`https://little-discoveries.pages.dev`) goes online in ~30 seconds — **$0/month forever**, unlimited bandwidth, global CDN, and automatic PWA install prompt on phones/tablets!
7. *(Optional)* Add a custom domain anytime under **Custom domains** (Cloudflare provisions free SSL automatically).

---

## Option B: GitHub Pages ($0/mo, Zero Extra Accounts)

1. Upload the 4 files (`index.html`, `manifest.json`, `sw.js`, `icon.svg`) to a public GitHub repo.
2. Open repo **Settings** → **Pages** → **Source:** `Deploy from a branch` → select `main` / `/ (root)` → **Save**.
3. Within 60 seconds your live site is online at `https://<your-username>.github.io/<repo-name>/`.

---

## How Parents Store & Back Up Data ($0/mo, 100% Private)

- **Zero backend cost, zero GDPR/COPPA risk:** All child profiles, Mastery Progress Cards, weekly schedules, and journal observations stay strictly on each family's device (`localStorage` + high-capacity `IndexedDB` for journal photos).
- **Multi-device transfer:** Parents click **Settings → ⬇️ Export Backup (JSON)** on one device and **⬆️ Import Backup (JSON)** on another.
- **Home-screen offline install:**
  - **Android / Chrome / Edge:** Tap **📲 Install App** in the top bar (or browser menu → *Install app*).
  - **iPhone / iPad (Safari):** Tap **Share** → **Add to Home Screen**.

---

## Updating Your Live Site Later

Whenever you update `index.html`, simply upload the new `index.html` and bump `CACHE_NAME` in `sw.js` (e.g., `v10` → `v11`). Every installed phone/tablet refreshes automatically the next time it touches Wi-Fi.

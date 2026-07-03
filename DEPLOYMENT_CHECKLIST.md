# Pre-Production Deployment Checklist — hiDeva

**Last Updated:** 2026-07-03

Use this checklist before deploying to production. Not all items are blockers, but all should be reviewed.

---

## 🔴 Critical (Blockers)

- [ ] **Supabase Project Created** — Project exists at https://supabase.com with a new database
- [ ] **Database Schema Applied** — Run `supabase-schema.sql` in the SQL Editor (all 5 tables + RLS policies created)
- [ ] **Supabase Auth Enabled** — Email/password provider enabled in Supabase Auth settings
- [ ] **Vercel Environment Variables Set:**
  - [ ] `SUPABASE_URL` (required)
  - [ ] `SUPABASE_ANON_KEY` (required)
  - [ ] `VERCEL_ANALYTICS_ID` (optional)
  - [ ] `GA4_MEASUREMENT_ID` (optional)
- [ ] **Domain Configured** — Your custom domain is connected to the Vercel project
- [ ] **Clean URL Rewrites Verified** — Test `/contact`, `/login`, `/dashboard` resolve correctly
- [ ] **Auth Flow Tested:**
  - [ ] Navigate to `/login` → log in
  - [ ] Navigate to `/dashboard` → loads with sidebar
  - [ ] Copy `/dashboard` URL → open in incognito → redirects to `/login`
  - [ ] Auth overlay shows briefly during session check (no blank flash)

---

## 🟡 High Impact (Recommended Before Launch)

- [ ] **Contact Form Tested** — Submit from `/contact` → data appears in Supabase `contacts` table
- [ ] **Waitlist Form Tested** — Submit from `/` → data appears in `waitlist` table
- [ ] **Duplicate Waitlist Email** — Submit same email twice → graceful success message (not error)
- [ ] **Admin Pages Verify Data:**
  - [ ] `/users` shows live user list
  - [ ] `/waitlist` shows live signup list
  - [ ] `/create-agent` shows live agent list + create form works
- [ ] **CSV Export Tested** — Click Export on Users, Waitlist, and Agents → downloads valid CSV
- [ ] **OG Image Looks Correct** — Test on https://cards-dev.twitter.com/validator or Facebook Sharing Debugger
- [ ] **Canonical URLs Updated** — Replace `https://hideva.ai` in all pages with your actual domain
- [ ] **Sitemap Submitted** — Submit `https://yourdomain.com/sitemap.xml` to Google Search Console
- [ ] **robots.txt Valid** — Verify at `https://yourdomain.com/robots.txt`

---

## 🟢 Medium Impact (Nice to Have)

- [ ] **Favicon Works** — Check all sizes on https://realfavicongenerator.net/favicon_checker
- [ ] **404 Page Styled** — Visit a non-existent URL → custom `404.html` appears
- [ ] **500 Page Styled** — (Harder to test naturally)
- [ ] **Mobile Menu Tested** — Open site on mobile, hamburger menu works on all pages
- [ ] **Dark Mode Toggle** — Works on admin pages and persists across reloads
- [ ] **Search Console Verification** — Add domain property in Google Search Console
- [ ] **Google Analytics Working** — Real-time view shows active users
- [ ] **Vercel Analytics Working** — Dashboard shows page views
- [ ] **Console Log Cleanup** — No `console.log` or `console.warn` in production (except Supabase config warning)

---

## 🔵 Post-Launch (Within First Week)

- [ ] **SSL Certificate** — Confirm HTTPS on all pages (Vercel provides this automatically)
- [ ] **Performance Test** — Run Lighthouse audit on `/`, expect 90+ on all categories
- [ ] **Accessibility Audit** — Test with axe DevTools or WAVE, fix any issues
- [ ] **Link Check** — Run a broken link checker on the live site
- [ ] **Supabase RLS Review** — Confirm `Allow all` policies were not accidentally left on any table
- [ ] **Backups** — Enable Supabase Point-in-Time Recovery (PITR) for production data
- [ ] **Rate Limits** — Consider enabling rate limiting on contact/waitlist forms if you get spam

---

## 📝 Domain Replacement Checklist

If your domain is not `hideva.ai`, update these files:

| File | What to Change |
|------|---------------|
| `html/index.html` | Canonical URL (`https://hideva.ai/`) |
| `html/index.html` | Schema.org `url` and `logo` fields |
| `html/index.html` | Open Graph `og:url` |
| `html/index.html` | Twitter Card `twitter:url` |
| `html/contact.html` | Canonical URL |
| `html/faq.html` | Canonical URL |
| `html/privacy.html` | Canonical URL |
| `html/terms.html` | Canonical URL |
| `html/security.html` | Canonical URL |
| `robots.txt` | Sitemap URL |
| `sitemap.xml` | All `<loc>` URLs |
| `assets/js/supabase.js` | Password reset redirect URL (line 48) |

---

## 🚨 Known Limitations

1. **Password reset redirect** points to `/html/login.html` — works fine with Vercel rewrites, but shows `.html` in the URL after redirect. Update `supabase.js` line 48 if you want a clean URL.
2. **RLS policies** currently grant full access to *any* authenticated user. If you need admin-only restrictions, add a role-based check.
3. **No email service** — contact form submissions go to Supabase only. Consider adding a Vercel Serverless Function to forward to `hello@yourdomain.com`.
4. **No pagination** — tables load all rows at once. For large datasets, add pagination in Supabase queries.

---

## ✅ Sign-Off

| Role | Name | Date | Status |
|------|------|------|--------|
| Developer | | | |
| QA | | | |
| SEO | | | |
| Launch | | | |

**All clear for launch?** Every 🔴 and 🟡 item must be checked before the site goes live.

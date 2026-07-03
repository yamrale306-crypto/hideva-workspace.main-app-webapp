# hiDeva - AI Voice Assistant Platform

A modern, premium landing page with a full admin dashboard for hiDeva — an AI-powered voice assistant platform.

---

## 🚀 Features

- **Modern Design**: Premium, minimal, and professional UI with smooth animations
- **Fully Responsive**: Optimized for all devices (mobile, tablet, desktop)
- **SEO Optimized**: Complete meta tags, Open Graph, Twitter Cards, and Schema.org markup
- **Analytics Ready**: Vercel Analytics and Google Analytics 4 integration
- **Performance Optimized**: Font preloading, lazy loading, and optimized assets
- **Accessibility**: WCAG compliant with proper ARIA labels and semantic HTML
- **Admin Dashboard**: Full-featured workspace with live Supabase data
- **Auth System**: Session-based route guards with loading overlays
- **Data Export**: CSV export on Users, Waitlist, and Agents tables

---

## 📁 Project Structure

```
hiDeva/
├── html/
│   ├── index.html              # Marketing landing page
│   ├── contact.html            # Contact form with Supabase integration
│   ├── faq.html                # FAQ page
│   ├── privacy.html            # Privacy Policy
│   ├── terms.html              # Terms of Service
│   ├── security.html           # Security information
│   ├── 404.html                # 404 error page
│   ├── 500.html                # 500 error page
│   ├── login.html              # Admin login
│   ├── register.html           # Admin registration
│   ├── forgot-password.html    # Password reset
│   ├── dashboard.html          # Admin dashboard
│   ├── users.html              # User management (CRUD + Export)
│   ├── add-user.html           # Add new user form
│   ├── user-details.html       # User detail view
│   ├── profile.html            # Admin profile
│   ├── create-agent.html       # Agent management (CRUD + Export)
│   ├── waitlist.html           # Waitlist management (CRUD + Export)
│   └── settings.html           # Workspace settings
├── assets/
│   ├── css/
│   │   ├── bootstrap.min.css
│   │   └── style.css           # Custom styles (~2800 lines)
│   ├── js/
│   │   ├── bootstrap.bundle.min.js
│   │   ├── config.example.js   # Supabase & analytics template
│   │   ├── config.js           # Generated at build (gitignored)
│   │   ├── main.js             # Core UI functionality
│   │   └── supabase.js         # Auth, database API, route guards
│   ├── images/
│   │   ├── og-image.jpg        # 1200x630 social share image
│   │   ├── favicon/
│   │   ├── avatar/
│   │   └── brand/
│   └── vendors/
│       └── bootstrap-icons/
├── scripts/
│   └── generate-config.js      # Build-time config generator
├── supabase-schema.sql         # Database tables and RLS policies
├── vercel.json                 # Vercel rewrites for clean URLs
├── robots.txt                  # Search engine directives (AI bot blocking)
├── sitemap.xml                 # XML sitemap (clean URLs)
├── .env.example                # Environment variables template
├── .gitignore                  # Excludes config.js and .env
└── README.md                   # This file
```

---

## 🗄️ Database Schema (Supabase)

| Table | Purpose | Access |
|-------|---------|--------|
| `app_users` | Team members (name, email, role, team, status) | Authenticated only |
| `agents` | AI agents (name, type, capabilities, status) | Authenticated only |
| `contacts` | Contact form submissions | Anonymous insert, authenticated read/manage |
| `waitlist` | Early access signups | Anonymous insert, authenticated read/manage |
| `settings` | Workspace configuration | Authenticated only |

All tables have **Row Level Security (RLS)** enabled.

---

## 🎨 Design System

### Colors
- **Primary**: #2563eb (Blue)
- **Secondary**: #0f766e (Teal)
- **Success**: #0f766e
- **Warning**: #d97706
- **Danger**: #dc2626
- **Dark**: #111827
- **Light**: #f8fafc

### Typography
- **Font Family**: Inter (Google Fonts)
- **Weights**: 400, 500, 600, 700, 800
- **Base Size**: 16px

---

## 📱 Pages Overview

### Marketing Pages (Public, Indexed)
| Page | Purpose |
|------|---------|
| `/` (index.html) | Hero, features, how-it-works, FAQ, waitlist signup |
| `/contact` | Contact form, company info, support details |
| `/faq` | Frequently asked questions |
| `/privacy` | Privacy policy |
| `/terms` | Terms of service |
| `/security` | Security measures and compliance |

### Admin Pages (Protected, Noindex)
| Page | Purpose |
|------|---------|
| `/login` | Admin login |
| `/register` | Account registration |
| `/forgot-password` | Password reset |
| `/dashboard` | Admin dashboard with metrics |
| `/users` | User management table + CSV export |
| `/add-user` | Add new user form |
| `/user-details` | User detail view |
| `/profile` | Admin profile |
| `/create-agent` | Agent management + CSV export |
| `/waitlist` | Waitlist entries + CSV export |
| `/settings` | Workspace configuration |

---

## 📊 Analytics Integration

### Vercel Analytics
1. Sign up at [Vercel](https://vercel.com)
2. Get your Analytics ID
3. Set `VERCEL_ANALYTICS_ID` in Vercel environment variables

### Google Analytics 4
1. Create a GA4 property at [Google Analytics](https://analytics.google.com)
2. Get your Measurement ID (format: `G-XXXXXXXXXX`)
3. Set `GA4_MEASUREMENT_ID` in Vercel environment variables

---

## 🔍 SEO Features

- ✅ Dynamic page titles and meta descriptions
- ✅ Open Graph tags (`og-image.jpg` generated at 1200x630)
- ✅ Twitter Card markup
- ✅ Schema.org structured data (Organization, WebSite, SoftwareApplication)
- ✅ Canonical URLs (clean URLs via Vercel rewrites)
- ✅ robots.txt with AI bot blocking
- ✅ XML sitemap (clean URLs, no `.html` extensions)
- ✅ Semantic HTML5 markup
- ✅ Proper heading hierarchy
- ✅ All admin pages have `noindex, nofollow` meta tag
- ✅ Image alt texts throughout

---

## 📝 Configuration

### Option A: Local Development (Manual)

```bash
# 1. Copy the example config
cp assets/js/config.example.js assets/js/config.js

# 2. Edit assets/js/config.js with your Supabase credentials
```

```javascript
window.SUPABASE_CONFIG = {
  url: "https://your-project-id.supabase.co",
  anonKey: "your-supabase-anon-key",
};

window.ANALYTICS_CONFIG = {
  vercelId: null,
  ga4Id: "G-XXXXXXXXXX",
};
```

### Option B: Production (Vercel, Automated)

Set environment variables in Vercel Project → Settings → Environment Variables:

| Variable | Required | Example |
|----------|----------|---------|
| `SUPABASE_URL` | ✅ Yes | `https://abc123.supabase.co` |
| `SUPABASE_ANON_KEY` | ✅ Yes | `eyJhbG...` |
| `VERCEL_ANALYTICS_ID` | ❌ No | your Vercel Analytics ID |
| `GA4_MEASUREMENT_ID` | ❌ No | `G-XXXXXXXXXX` |

Deploy will auto-run `npm run build` which generates `assets/js/config.js` from env vars.

---

## 🔧 Development

### Local Development
```bash
# 1. Configure config.js (see above)
# 2. Run a local server
python -m http.server 8000
# 3. Open http://localhost:8000/html/
```

### Production Deployment (Vercel)

1. **Supabase:** Run `supabase-schema.sql` in your Supabase project's SQL Editor
2. **Vercel env vars:** Set the four variables above
3. **Deploy:** Connect your GitHub repo to Vercel — `vercel.json` handles clean URL rewrites
4. **Domain:** Update `https://hideva.ai` references in meta tags to your actual domain
5. **Search Console:** Submit sitemap to Google Search Console

### Clean URL Rewrites (Vercel)

`vercel.json` handles these automatically:
- `/contact` → `/html/contact.html`
- `/faq` → `/html/faq.html`
- `/users` → `/html/users.html`
- `/assets/*` → `/assets/*` (direct pass-through)
- `/robots.txt` → `/robots.txt` (direct)
- `/sitemap.xml` → `/sitemap.xml` (direct)

---

## 🛡️ Security

- **RLS policies** restrict all admin data to authenticated users
- **Public forms** (contact, waitlist) allow anonymous inserts but authenticated-only reads
- **Route guards** on all admin pages redirect unauthenticated users to `/login`
- **Auth loading overlay** prevents UI flash before redirect
- **Session timeout** protection (10s auth check timeout)
- **No secrets** in committed code — `config.js` is `.gitignore`d
- **AI bot blocking** in `robots.txt` (GPTBot, Claude, etc.)

---

## 📄 License

Design and Code is Copyright © 2026 hiDeva Inc.  
Licensed under MIT License.

## 👥 Author

Designed and developed by the hiDeva team.

---

**Note:** This is a static HTML/CSS/JS website with a Node.js build script for configuration generation. No heavy frontend framework is used.

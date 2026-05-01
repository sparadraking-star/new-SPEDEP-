# ibda3 Platform Specification

**Morocco's #1 Creative Freelance Platform**

## Quick Reference

### Framework Stack
- **Frontend**: React + Vite + TypeScript
- **Routing**: wouter (NOT react-router-dom)
- **Styling**: Tailwind CSS + tw-animate-css
- **UI Components**: Radix UI (use directly, no shadcn wrapper)
- **State Management**: Zustand ^5.0.3
- **Auth + Database**: @supabase/supabase-js ^2.102.1
- **i18n**: i18next ^26 + react-i18next ^17 + i18next-browser-languagedetector
- **Forms**: react-hook-form + @hookform/resolvers + zod
- **Animations**: framer-motion
- **Charts**: recharts ^2.15.2
- **Icons**: lucide-react + react-icons
- **Toasts**: sonner (NO alert())
- **Themes**: next-themes
- **Data Fetching**: @tanstack/react-query

### Critical Rules
- **Routing**: ALL routes use wouter. Never import react-router-dom.
- **Toasts**: ALL notifications use sonner. Never use alert().
- **Dark Mode**: Use next-themes only.
- **Radix UI**: All primitives available — use directly without shadcn.

---

## Database Schema

### Tables
1. **profiles** — User accounts (client/creative/admin)
2. **portfolio_items** — Creative work samples (images/videos)
3. **packages** — Tiered service offerings
4. **messages** — Direct messaging
5. **projects** — Client project postings
6. **reviews** — Project ratings & feedback
7. **notifications** — Activity alerts
8. **saved_creatives** — Bookmarked profiles
9. **profile_views** — Analytics tracking
10. **sample_requests** — Free work requests
11. **site_settings** — Admin configuration

All tables have RLS enabled. Run `SUPABASE_SCHEMA.sql` in Supabase Dashboard > SQL Editor.

### RLS Policies
- **Profiles**: Public read; own update/insert
- **Messages**: Own read/insert
- **Notifications**: Own read
- **Saved creatives**: Own all
- **Portfolio**: Public read; own all
- **Packages**: Public read; own all

---

## Environment Setup

### .env.local
```
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
VITE_ADMIN_EMAIL=your@email.com
```

### Supabase Configuration

**Authentication**:
- Enable OAuth: Google, Facebook, Apple, LinkedIn
- Site URL: http://localhost:5173
- Redirect URLs:
  - http://localhost:5173/auth/callback
  - https://yourdomain.com/auth/callback

**Storage Buckets**:
- `avatars` — Public ON, Max 5MB
- `portfolio` — Public ON, Max 200MB

---

## Directory Structure

```
src/
├── lib/
│   ├── supabase.ts
│   └── utils.ts (cn helper)
├── store/
│   └── useAuthStore.ts (Zustand)
├── data/
│   ├── categories.ts (4 with colors/icons)
│   └── seedCreatives.ts (12 mock profiles)
├── i18n/
│   ├── index.ts
│   └── locales/
│       ├── fr.json
│       ├── en.json
│       └── ar.json
├── hooks/
│   ├── useScrollAnimation.ts
│   └── useUnreadCount.ts
├── components/
│   ├── layout/
│   │   ├── Navbar.tsx
│   │   ├── Sidebar.tsx
│   │   ├── Footer.tsx
│   │   └── BackButton.tsx
│   ├── auth/
│   │   ├── AuthPage.tsx
│   │   ├── RoleSelector.tsx
│   │   └── AuthCallback.tsx
│   ├── profile/
│   │   ├── AvatarUpload.tsx
│   │   ├── ProfileGate.tsx
│   │   └── ClientGate.tsx
│   ├── ui/ (Radix primitives)
│   └── shared/
│       ├── CreativeCard.tsx
│       ├── CreativeCardSkeleton.tsx
│       └── CategoryCard.tsx
├── pages/
│   ├── Home.tsx
│   ├── Auth.tsx
│   ├── Browse.tsx
│   ├── BrowseCategory.tsx
│   ├── Join.tsx (creative registration)
│   ├── Profile.tsx
│   ├── Dashboard.tsx
│   ├── Messages.tsx
│   ├── Notifications.tsx
│   ├── Settings.tsx
│   ├── Admin.tsx
│   └── NotFound.tsx
├── App.tsx (routes + providers)
└── main.tsx
```

---

## Auth Flow

### Sign Up (Google OAuth)
1. User clicks "Continue with Google" on `/auth`
2. Select role (client/creative) → saved to localStorage `ibda3_pending_role`
3. Redirect to Google → Google OAuth → `/auth/callback`
4. AuthCallback.tsx:
   - Fetches session
   - Reads pending role
   - Upserts profile with role
   - Redirects: creative → `/join`, client → `/browse` or saved location

### Profile Gates
- **Creative**: Must complete: name, username, city, bio, category, skills, price, avatar
  - Blocking full-screen form
  - Cannot skip
- **Client**: Must complete: name, city, phone
  - Blocking full-screen form or skip option

---

## Key Features

### Browse Page (/browse)
- Requires: auth + client profile
- Shows 4 category cards
- Click → /browse/[slug]
- Filtered grid of creatives

### Creative Registration (/join)
- 4-step multi-step form:
  1. Choose category
  2. Profile info (react-hook-form + zod)
  3. Portfolio upload (drag & drop to Supabase Storage)
  4. Preview + publish
- On success: canvas-confetti celebration

### Dashboard (/dashboard)
- Creative: stats + profile completion ring + activity feed
- Client: projects + saved creatives + recently viewed

### Messages (/messages)
- Realtime messaging with supabase.channel()
- Mark as read
- Empty state guidance

### Admin (/admin)
- User management table
- Verification queue
- Revenue stats
- Site settings (featured creatives, announcements)

---

## Design System

### Colors (CSS Variables)
```css
:root {
  --teal: #1D9E75;
  --teal-dark: #0F6E56;
  --teal-light: #E1F5EE;
  --purple: #534AB7;
  --purple-dark: #3C3489;
  --purple-light: #EEEDFE;
  --blue: #185FA5;
  --blue-light: #E6F1FB;
  --amber: #854F0B;
  --amber-light: #FAEEDA;
}
```

### Dark Mode (next-themes)
- Class strategy: `.dark` and `.light` on `<html>`
- CSS variables for --bg, --bg2, --bg3, --border, --text, --text2
- localStorage key: `theme`
- Prevent flash: script in index.html head

### Typography
- **Headings**: Syne 800 (serif)
- **Body**: DM Sans 400 (sans-serif)
- **Arabic**: Noto Sans Arabic

### Animations
- framer-motion for page transitions, stagger, scroll reveal, spring buttons
- tw-animate-css for utility animations
- custom keyframes: fadeIn, slideUp, pulseDot, float

---

## Testing Checklist

### Auth
- [ ] Google login → creates profile → redirects correctly
- [ ] Facebook login (if configured)
- [ ] Sign up with email → verify email
- [ ] Password reset flow

### Creative Flow
- [ ] /join shows 4-step form
- [ ] Upload avatar → crops → saves to Supabase Storage
- [ ] Portfolio upload → drag & drop → progress bar
- [ ] Publish → confetti → redirect to profile
- [ ] Profile completion score updates

### Client Flow
- [ ] Sign in as client
- [ ] /browse shows categories
- [ ] Click category → /browse/[slug]
- [ ] Filter by city, availability, sort
- [ ] Click creative → view profile
- [ ] Save creative → heart icon updates
- [ ] WhatsApp button opens wa.me link

### Features
- [ ] Language switch (FR/EN/AR) → RTL for Arabic
- [ ] Dark mode toggle
- [ ] Messages list → click to open chat
- [ ] Send message → realtime update
- [ ] Notifications appear in bell icon

---

## Moroccan-Specific Features

1. **WhatsApp Integration**: "Contact on WhatsApp →" button
2. **Cities**: Casa, Rabat, Marrakech, Fes, Agadir, Tanger, Meknes, Oujda, Other
3. **Currency**: MAD (Moroccan Dirham)
4. **Languages**: Arabic (RTL), French, English
5. **Phone Format**: Moroccan numbers (+212...)

---

## Performance Considerations

- Images: Optimize portfolio uploads (max 200MB)
- Avatars: Max 5MB
- Pagination: Use offset/limit on large tables
- Realtime: Use channels for messages, notifications
- Cache: @tanstack/react-query for API calls
- Analytics: track profile_views realtime

---

## Deployment

- **Frontend**: Vercel, Netlify, or self-hosted
- **Backend**: Supabase (PostgreSQL)
- **Storage**: Supabase Storage (S3-compatible)
- **Auth**: Supabase Auth (OAuth2)

---

## Support

See SUPABASE_SCHEMA.sql for full DDL.
Contact: your@email.com

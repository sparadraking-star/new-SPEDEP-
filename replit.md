# ibda3 — Morocco's Creative Marketplace

Frontend-only React + Vite + TypeScript marketplace connecting Moroccan clients with video editors, UI/UX designers, developers, and photographers.

## Architecture

- **Monorepo** managed by pnpm; single artifact at `artifacts/ibda3` (web).
- **Routing**: wouter (NOT react-router-dom).
- **Toasts**: sonner.
- **Theme**: next-themes (dark default, light + system available; flash-prevention script in `index.html`).
- **State**: Zustand with persist (`src/store/useAuthStore.ts`); auth is stubbed (no Supabase yet) and persisted to `ibda3-auth` localStorage.
- **i18n**: i18next with three locales (`fr` default, `en`, `ar`); RTL swap on Arabic; `Noto Sans Arabic` font swap via CSS.
- **UI primitives**: Radix UI under `src/components/ui/*` — used directly.
- **Animations**: framer-motion (page transitions, scroll reveals, animated counters, AnimatePresence on Auth showcase / Join steps).
- **Charts**: recharts (Dashboard, Admin overview).
- **Confetti**: canvas-confetti on `/join` publish.

## Brand
- Fonts: `Syne` (display/headings), `DM Sans` (body), `Noto Sans Arabic` (RTL).
- Colors (CSS vars in `src/index.css`):
  - teal `#1D9E75` (primary), purple `#534AB7`, blue `#185FA5`, amber `#D97706`.
- Dark default; tokens defined as HSL space-separated triples.

## Pages
| Route | File |
|---|---|
| `/` | `pages/Home.tsx` (10 sections: hero, stats, paths, bento, categories, featured, how-it-works, testimonials, footer CTA, footer) |
| `/browse` | `pages/Browse.tsx` |
| `/browse/:category` | `pages/BrowseCategory.tsx` (search + city + availability + sort) |
| `/profile/:username` | `pages/Profile.tsx` (cover, tabs: Portfolio / Packages / Reviews; sticky right card with WhatsApp) |
| `/auth` | `pages/Auth.tsx` (two-column, role tabs, social stubs, react-hook-form) |
| `/auth/callback` | `pages/AuthCallback.tsx` |
| `/join` | `pages/Join.tsx` (4-step onboarding + confetti) |
| `/dashboard` | `pages/Dashboard.tsx` (recharts sparklines + area chart + completion ring) |
| `/messages` | `pages/Messages.tsx` |
| `/notifications` | `pages/Notifications.tsx` |
| `/settings` | `pages/Settings.tsx` (Tabs incl. theme/lang + danger zone with AlertDialog) |
| `/admin` | `pages/Admin.tsx` (sidebar + Overview/Users/Verification) |
| `*` | `pages/not-found.tsx` |

## Mock data
- `src/data/categories.ts` — 4 categories with lucide icons.
- `src/data/seedCreatives.ts` — 12 creatives (3 per category) with portfolios, packages, ratings, plus `findCreative` and `filterCreatives` helpers.

## API integration

- **Centralized client**: `src/lib/api.ts` — all fetch calls go through here using `Authorization: Bearer VITE_Z_API_KEY` + `apikey: VITE_Z_API_KEY` headers to `https://cylqmrwbohdrrrxbiiko.supabase.co/rest/v1/`.
- **Secret**: `VITE_Z_API_KEY` stored in Replit secrets (never hardcoded). In other environments, copy `.env.example` → `.env.local`.
- **Graceful fallback**: if the API returns 0 results or errors, `BrowseCategory` automatically uses the local seed data so the UI always shows content.
- **Supabase setup needed**: run the SQL in the Level 2 prompt (profiles table + RLS) in the Supabase dashboard, then insert profiles to see real data replace the fallback.
- **Vercel deploy**: `vercel.json` in `artifacts/ibda3/` rewrites all paths to `index.html` for SPA routing.

## Notes for future work
- All `<Link>` usages are flattened (single anchor) for wouter v3 compatibility — do not nest `<a>` inside `<Link>`.
- Auth flow is stubbed: `signIn(role, email, full_name?)` immediately creates a fake user. Wire up Supabase later by replacing the body of these methods in `useAuthStore`.
- Demo profiles banner appears in `BrowseCategory` to flag mock data.
- Lazy-loaded routes in `App.tsx` with Suspense fallback spinner.
- Auth + AuthCallback render full-bleed (no Navbar/Footer).

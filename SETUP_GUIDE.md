# ibda3 Setup Guide

## Step 1: Supabase Configuration

### 1.1 Create Supabase Project
- Go to [supabase.com](https://supabase.com)
- Create new project
- Wait for project to initialize

### 1.2 Run Schema
1. Go to **SQL Editor**
2. Create new query
3. Copy entire contents of `SUPABASE_SCHEMA.sql`
4. Run the query
5. Wait for completion

### 1.3 Configure OAuth Providers

**Authentication > Providers**:

**Google**:
- Enable provider
- Add OAuth 2.0 credentials from Google Cloud Console
- Client ID and Secret

**Facebook**:
- Enable provider  
- Add App ID and Secret from Facebook Developers

**GitHub** (optional):
- Enable provider
- Add Client ID and Secret

**Site URL Configuration**:
1. Go to **Authentication > URL Configuration**
2. Site URL: `http://localhost:5173`
3. Redirect URLs:
   ```
   http://localhost:5173/auth/callback
   https://yourdomain.com/auth/callback
   ```

### 1.4 Storage Buckets

Go to **Storage** and create:

**Bucket: avatars**
- Public: ON
- Max file size: 5 MB

**Bucket: portfolio**
- Public: ON  
- Max file size: 200 MB

## Step 2: Environment Setup

1. Copy your Supabase project URL and anon key from **Settings > API**
2. Update `.env.local` in `artifacts/ibda3/`:
   ```
   VITE_SUPABASE_URL=https://xxxxxxxxxxxx.supabase.co
   VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
   VITE_ADMIN_EMAIL=your@email.com
   ```

## Step 3: Start Development Server

```bash
cd artifacts/ibda3
pnpm dev
```

Open: `http://localhost:5175`

## Step 4: Testing Checklist

### Auth Flow
- [ ] Click "Sign in" → navigate to `/auth`
- [ ] Select role (client/creative)
- [ ] Click "Continue with Google"
- [ ] Complete Google OAuth login
- [ ] Redirected to `/auth/callback`
- [ ] If creative → redirect to `/join`
- [ ] If client → redirect to `/browse`

### Client Flow
- [ ] Sign in as client
- [ ] See `/browse` with 4 category cards
- [ ] Click category → `/browse/[slug]`
- [ ] See empty state (no creatives yet)

### Creative Flow
- [ ] Sign in as creative
- [ ] See `/join` with 4-step form
- [ ] Form validation working
- [ ] Can navigate between steps

### Settings
- [ ] Sign in → navigate to `/settings`
- [ ] Toggle theme (light/dark)
- [ ] Switch language (EN/FR/AR)
- [ ] Click "Sign out" → clears auth → navigate to `/`

## Step 5: Seed Data (Optional)

To populate demo creatives, create a hook in `src/hooks/useSeedCreatives.ts` that inserts mock data:

```typescript
const seedCreatives = async () => {
  // Insert 3 creatives per category (video, ui, dev, photo)
  // For each: name, role, city, price, skills, showreel
}
```

## Troubleshooting

### Errors on `/auth`
- Check `.env.local` has correct VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY
- Verify OAuth providers configured in Supabase
- Check browser console for detailed errors

### Errors on `/auth/callback`
- Redirect URL not configured in Supabase
- Check Supabase logs for auth errors
- localStorage `ibda3_pending_role` might be missing

### Supabase Connection Failed
- Verify internet connection
- Check VITE_SUPABASE_URL is correct (no trailing slash)
- Check ANON_KEY not expired

### Missing Radix UI Components
- Ensure all UI components imported from `@/components/ui/`
- Run `pnpm install` to verify dependencies

## Environment Variables

Create `.env.local`:
```
VITE_SUPABASE_URL=
VITE_SUPABASE_ANON_KEY=
VITE_ADMIN_EMAIL=
```

**Never commit `.env.local` to git!** Add to `.gitignore`.

## Next Steps

1. Implement Home page with hero section
2. Build Browse category selection + filtering
3. Create Join (creative registration) multi-step form
4. Build Profile pages
5. Implement Navbar with auth state
6. Add realtime messaging
7. Deploy to production

---

**Happy building! 🚀**

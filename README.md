# StoryVerse AI — Website

Original short stories in Bangla & English. Next.js website that reads published
stories from the owner's Supabase database (`public.stories`, `is_published = true`).

## What works now
- Home with categories, story list, story reading page
- Search + category + language filter (Bangla / English)
- Copy, share, save-on-this-device
- Privacy, Terms, and an honest "What works" page (`/status`)
- Login and admin pages are honest placeholders (coming soon, owner-only)

## Environment variables (Vercel)
Set these in Vercel > Project > Settings > Environment Variables:

```
NEXT_PUBLIC_SUPABASE_URL=https://vdmycxylmoeehdgfajbp.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=<anon / publishable key from Supabase > Project Settings > API>
```

Never put the `service_role` key in this website. The anon key is public and is
protected by Row Level Security (only published stories can be read).

Without the key, the site runs in preview mode with the 17 stories bundled in
`lib/fallback-stories.json` and shows a preview notice.

## Deploy steps (owner, one step at a time)
1. **GitHub:** create a new repository named `storyverse-ai` in your own GitHub
   account, then upload all files from this `website/` folder into it.
2. **Vercel:** open your Vercel account > Add New > Project > Import the
   `storyverse-ai` GitHub repository. Framework preset: Next.js (auto-detected).
3. **Env vars:** before/after first deploy, add the two variables above in
   Vercel > Project > Settings > Environment Variables, then Redeploy.
4. Open the Vercel live link — everyone sees the same stories from your
   Supabase database. New published stories appear automatically (within ~1 min).

## Local run
```
npm install
npm run dev
```

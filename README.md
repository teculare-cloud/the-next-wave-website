# The Next Wave — editable website starter

This is a mobile-friendly website starter with:
- Home page, creative categories, search, opportunities/events placeholders
- Email/password sign-up and login when connected to Supabase
- Member profile editing
- Public display of approved creative profiles
- Purple / black / off-white styling

## Important
The download is website source code, not a live published website yet. It needs a Supabase project (database + authentication) and web hosting. No passwords or secret keys are included.

## Setup (one-time)
1. Create a Supabase project at https://supabase.com.
2. In Supabase, open **SQL Editor**, paste `schema.sql`, and run it.
3. Open **Project Settings → API**. Copy the Project URL and the `anon` / publishable key.
4. In this folder, duplicate `config.example.json` and rename the copy to `config.json`. Put the URL and anon key into it.
5. Upload the folder to a static host such as Netlify or Cloudflare Pages. Keep `index.html` and `config.json` in the published root.
6. Open the website URL and test account creation. Supabase email confirmation may need to be completed.
7. When a creative registers, review their profile in Supabase → Table Editor → profiles. Set `is_approved` to `true` to show it publicly. Assign a unique `creative_id` such as NX001.

## Editing
- Website wording, categories and colours are in `index.html`.
- Members can edit their own profile after signing in.
- Admin approvals are managed in the Supabase dashboard for this first version.
- Events and opportunities are currently display placeholders; a later version can add admin forms for publishing them.
- Image upload/storage is not enabled in this first version; members can add a portfolio link.

## Safety
Only use the Supabase anon/publishable key in `config.json`. Never put a Supabase `service_role` key in browser code. Keep database row-level security enabled.

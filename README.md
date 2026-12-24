# The Next Wave — website starter

This is a mobile-friendly static HTML website starter with:
- Home page, creative categories and search
- Opportunities and events placeholder sections
- Supabase email/password sign-up and login (after configuration)
- Member profile editing and approved public profile display

## Files
- `index.html` — website
- `config.example.json` — template only
- `config.json` — your private project configuration; create this from the example and keep it beside index.html
- `schema.sql` — initial database setup reference
- `netlify.toml` — tells Netlify this is a plain static site, not a Hugo or Next.js app

## Important setup notes
1. Keep `index.html`, `config.json`, and `netlify.toml` together in the published root.
2. `config.json` must contain your Supabase Project URL and the browser-safe Publishable/anon key only.
3. Never put a Supabase Secret or service_role key in the website.
4. Do not rerun `schema.sql` if your `profiles` table and policies have already been created.
5. The first version supports member sign-up/login, profile editing, and display of approved profiles. Admin approvals are done in Supabase for now. Events/opportunities are placeholders, and portfolio image upload is not yet implemented.

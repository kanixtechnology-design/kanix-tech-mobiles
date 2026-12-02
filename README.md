# KANIX TECH MOBILE — Netlify project

## Deploy
1. Create a Supabase project. Run `supabase-schema.sql` in its SQL Editor.
2. Create a Gmail App Password (requires Google 2-Step Verification).
3. Upload/connect this project to Netlify. For Netlify Functions, use a Git-connected deploy (not a static-only drag-and-drop publish).
4. Netlify → Site configuration → Environment variables: set `SUPABASE_URL`, `SUPABASE_SERVICE_KEY` (Supabase service_role secret), `GMAIL_USER`, `GMAIL_APP_PASSWORD`, `OWNER_EMAIL`.
5. Redeploy after setting variables.

The appointment form intentionally does not claim a booking succeeded until the backend is configured. Requests are saved as `requested`, not confirmed; owner contacts customer to confirm. No payment/deposit is collected online. The database blocks duplicate active date/time slots.

Service area has not been confirmed, so no city/coverage claim is made. Add your actual service area to the page after confirming it. Never put the Supabase service-role key in public files or GitHub.

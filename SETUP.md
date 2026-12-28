# EasyBuying & Selling — website project

## Included
- Responsive Zambia-focused marketplace design with Zambian flag-inspired colours.
- Category browsing, product search, town filters and price sorting.
- Supabase integration for email/password accounts, shared listings and image uploads.
- Seller listing form and WhatsApp contact.
- SQL setup for database tables, row-level security and listing image storage.

**This is a deployable website project, not yet a public live marketplace.** Real accounts, shared listings and photo uploads activate after you connect Supabase and deploy the site. The visible sample listings are examples only, not real seller offers.

## 1. Connect Supabase
1. Create a project at https://supabase.com/.
2. Open its SQL Editor and run all of `supabase_setup.sql`.
3. Go to Project Settings → API. Copy the Project URL and anon/public key.
4. Open `index.html` in a text editor. Replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` with those values.
5. Save. Never put a `service_role` key in the browser.

## 2. Test locally
Because the site uses JavaScript modules, serve the folder with a local web server rather than opening the HTML directly. In this folder run `python -m http.server 8000`, then visit http://localhost:8000.

Test registration, email verification if enabled, login, posting a listing, image upload and WhatsApp contact.

## 3. Publish online
Deploy this folder to Netlify, Vercel or Cloudflare Pages. Test with the free host URL first. Register easybuyingandselling.co.zm later and connect it using your host's DNS instructions.

## Before public launch
- Configure Supabase Auth email settings and redirect URLs for your deployed domain.
- Test on phones and desktop.
- Build a secure admin/moderation dashboard (not included in this starter project).
- Add privacy notice, terms, prohibited-items policy, report-listing process and support contact.
- Set up backups and monitoring.
- Do not hold buyer funds until payment processing, refunds, disputes and compliance are properly designed.

## Agreed model
Free registration and basic listings at launch. Potential later revenue: featured listings and business seller plans. Initial buyer/seller communication is WhatsApp; no integrated checkout or payment protection is provided.

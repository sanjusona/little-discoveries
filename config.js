// Little Discoveries — Free Cloud Database & Multi-User Auth Config (Supabase)
// -----------------------------------------------------------------------------
// HOW TO ENABLE CLOUD SYNC FOR 100s–10,000+ FAMILIES ($0/month on Supabase Free Tier):
// 1. Create a free project at supabase.com and run supabase/schema.sql in SQL Editor.
// 2. Go to Project Settings -> API and copy your Project URL and "anon public" key.
// 3. Paste both values below, save this file, and redeploy to Cloudflare Pages!
//
// SECURITY NOTE: The "anon public" key is SAFE to put in browser code ONLY because
// supabase/schema.sql enables strict Row-Level Security (auth.uid() = user_id).
// NEVER paste your "service_role" secret key here!
//
// Leave both strings empty ("") to run in 100% Free Local-First Offline Mode.
window.LD_CLOUD_CONFIG = {
  supabaseUrl: "https://gudtksmvtzcszniwuzue.supabase.co",
  supabaseAnonKey: "sb_publishable_dvbqFg47WpnY6c9oZEerVQ_UKTy0L5l",
  appName: "Little Discoveries"
};

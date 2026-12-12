-- ============================================================================
-- Little Discoveries — Production PostgreSQL Schema for Supabase ($0 Free Tier)
-- Supports 100s to 50,000+ monthly active families with strict per-user privacy.
--
-- HOW TO RUN:
-- 1. Open your Supabase project -> SQL Editor -> New Query
-- 2. Paste this entire file and click "Run"
-- ============================================================================

-- 1. Main per-family state table (stores profiles, completed activities, mastery,
--    word lab 3-period progress, custom words, weekly plans, daily habits & journal notes)
CREATE TABLE IF NOT EXISTS public.family_state (
  user_id      uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  state_json   jsonb NOT NULL DEFAULT '{}'::jsonb,
  child_count  integer NOT NULL DEFAULT 1,
  client_ts    bigint NOT NULL DEFAULT 0,
  created_at   timestamptz NOT NULL DEFAULT now(),
  updated_at   timestamptz NOT NULL DEFAULT now()
);

-- Index for fast admin health/activity queries
CREATE INDEX IF NOT EXISTS idx_family_state_updated_at
  ON public.family_state (updated_at DESC);

-- 2. Automatic updated_at timestamp trigger
CREATE OR REPLACE FUNCTION public.touch_family_state_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_family_state_updated_at ON public.family_state;
CREATE TRIGGER trg_family_state_updated_at
  BEFORE UPDATE ON public.family_state
  FOR EACH ROW
  EXECUTE FUNCTION public.touch_family_state_updated_at();

-- 3. Strict Row-Level Security (RLS)
-- Guarantees every signed-in family can ONLY read, write, update, or delete
-- their OWN row (auth.uid() = user_id). Zero cross-family data leakage!
ALTER TABLE public.family_state ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Families can read own state" ON public.family_state;
CREATE POLICY "Families can read own state"
  ON public.family_state
  FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Families can insert own state" ON public.family_state;
CREATE POLICY "Families can insert own state"
  ON public.family_state
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Families can update own state" ON public.family_state;
CREATE POLICY "Families can update own state"
  ON public.family_state
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Families can delete own state" ON public.family_state;
CREATE POLICY "Families can delete own state"
  ON public.family_state
  FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- 4. Grant table permissions strictly to authenticated users (never anonymous)
REVOKE ALL ON public.family_state FROM anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.family_state TO authenticated;

-- 5. Optional: Zero-PII health query you can run anytime in SQL Editor to see growth:
-- SELECT
--   count(*) AS total_families,
--   sum(child_count) AS total_child_profiles,
--   count(*) FILTER (WHERE updated_at > now() - interval '7 days') AS active_last_7_days
-- FROM public.family_state;

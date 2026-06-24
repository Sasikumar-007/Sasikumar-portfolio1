-- ============================================================
--  SASIKUMAR B PORTFOLIO — SUPABASE DATABASE SETUP
--  Run this entire script in:
--  Supabase Dashboard → SQL Editor → New Query → Run
-- ============================================================

-- 1. CONTACTS TABLE (stores messages from portfolio contact form)
CREATE TABLE IF NOT EXISTS contacts (
  id          uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name        text NOT NULL,
  email       text NOT NULL,
  phone       text,
  subject     text DEFAULT 'Portfolio Inquiry',
  message     text NOT NULL,
  created_at  timestamptz DEFAULT now()
);

-- 2. VISITORS TABLE (tracks every portfolio page visit)
CREATE TABLE IF NOT EXISTS visitors (
  id          uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  page        text DEFAULT 'portfolio',
  referrer    text,
  device      text,
  visit_time  timestamptz DEFAULT now()
);

-- 3. NEWSLETTER TABLE (optional email subscriptions)
CREATE TABLE IF NOT EXISTS newsletter (
  id         uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  email      text UNIQUE NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- ============================================================
--  ROW LEVEL SECURITY — required for anon key access
-- ============================================================

ALTER TABLE contacts  ENABLE ROW LEVEL SECURITY;
ALTER TABLE visitors  ENABLE ROW LEVEL SECURITY;
ALTER TABLE newsletter ENABLE ROW LEVEL SECURITY;

-- Allow anyone (anon) to INSERT a contact message
DROP POLICY IF EXISTS "anon_insert_contacts"  ON contacts;
CREATE POLICY "anon_insert_contacts"
  ON contacts FOR INSERT TO anon WITH CHECK (true);

-- Allow anyone to INSERT a visitor record
DROP POLICY IF EXISTS "anon_insert_visitors"  ON visitors;
CREATE POLICY "anon_insert_visitors"
  ON visitors FOR INSERT TO anon WITH CHECK (true);

-- Allow anon to SELECT contacts (needed for counting messages in hero stats)
DROP POLICY IF EXISTS "anon_select_contacts"  ON contacts;
CREATE POLICY "anon_select_contacts"
  ON contacts FOR SELECT TO anon USING (true);

-- Allow anon to SELECT visitors (needed for today's visitor count badge)
DROP POLICY IF EXISTS "anon_select_visitors"  ON visitors;
CREATE POLICY "anon_select_visitors"
  ON visitors FOR SELECT TO anon USING (true);

-- Allow anon to INSERT newsletter subscription
DROP POLICY IF EXISTS "anon_insert_newsletter" ON newsletter;
CREATE POLICY "anon_insert_newsletter"
  ON newsletter FOR INSERT TO anon WITH CHECK (true);

-- ============================================================
--  VERIFY — run these SELECTs to confirm tables exist
-- ============================================================
SELECT 'contacts'  AS table_name, count(*) AS rows FROM contacts
UNION ALL
SELECT 'visitors'  AS table_name, count(*) AS rows FROM visitors
UNION ALL
SELECT 'newsletter' AS table_name, count(*) AS rows FROM newsletter;

-- ============================================================
--  DONE! Your Supabase backend is ready.
--  Tables: contacts, visitors, newsletter
--  The portfolio will now:
--   • Save every contact form submission to `contacts`
--   • Log every page visit to `visitors`
--   • Show live message count in the hero stats
--   • Show today's visitor count as a floating badge
-- ============================================================

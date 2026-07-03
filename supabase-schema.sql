-- ============================================================
-- hiDeva: Supabase Database Schema
-- Run this SQL in your Supabase project's SQL Editor
-- ============================================================

-- 1. App Users (managed team members)
CREATE TABLE IF NOT EXISTS app_users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone TEXT,
  role TEXT NOT NULL DEFAULT 'Viewer',
  team TEXT NOT NULL DEFAULT 'Operations',
  notes TEXT,
  status TEXT NOT NULL DEFAULT 'Active',
  avatar_url TEXT
);

-- 2. AI Agents
CREATE TABLE IF NOT EXISTS agents (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  name TEXT NOT NULL,
  type TEXT NOT NULL,
  description TEXT NOT NULL,
  team TEXT NOT NULL,
  owner TEXT NOT NULL,
  capabilities TEXT[] DEFAULT '{}',
  status TEXT NOT NULL DEFAULT 'Draft',
  priority TEXT NOT NULL DEFAULT 'Medium',
  notes TEXT
);

-- 3. Contact form submissions
CREATE TABLE IF NOT EXISTS contacts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  company TEXT,
  subject TEXT NOT NULL,
  message TEXT NOT NULL
);

-- 4. Waitlist signups
CREATE TABLE IF NOT EXISTS waitlist (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  use_case TEXT
);

-- 5. Workspace settings
CREATE TABLE IF NOT EXISTS settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  workspace_name TEXT NOT NULL DEFAULT 'hiDeva Workspace',
  default_language TEXT NOT NULL DEFAULT 'English',
  email_alerts BOOLEAN DEFAULT TRUE,
  weekly_reports BOOLEAN DEFAULT TRUE,
  two_factor_auth BOOLEAN DEFAULT FALSE
);

-- ============================================================
-- Row Level Security (RLS)
-- ============================================================
ALTER TABLE app_users ENABLE ROW LEVEL SECURITY;
ALTER TABLE agents    ENABLE ROW LEVEL SECURITY;
ALTER TABLE contacts  ENABLE ROW LEVEL SECURITY;
ALTER TABLE waitlist  ENABLE ROW LEVEL SECURITY;
ALTER TABLE settings  ENABLE ROW LEVEL SECURITY;

-- Drop legacy permissive policies (safe for re-runs)
DROP POLICY IF EXISTS "Allow all on app_users" ON app_users;
DROP POLICY IF EXISTS "Allow all on agents" ON agents;
DROP POLICY IF EXISTS "Allow all on contacts" ON contacts;
DROP POLICY IF EXISTS "Allow all on waitlist" ON waitlist;
DROP POLICY IF EXISTS "Allow all on settings" ON settings;

DROP POLICY IF EXISTS "Authenticated full access to app_users" ON app_users;
DROP POLICY IF EXISTS "Authenticated full access to agents" ON agents;
DROP POLICY IF EXISTS "Authenticated full access to settings" ON settings;
DROP POLICY IF EXISTS "Anonymous can submit contacts" ON contacts;
DROP POLICY IF EXISTS "Authenticated can read contacts" ON contacts;
DROP POLICY IF EXISTS "Authenticated can manage contacts" ON contacts;
DROP POLICY IF EXISTS "Anonymous can join waitlist" ON waitlist;
DROP POLICY IF EXISTS "Authenticated can read waitlist" ON waitlist;
DROP POLICY IF EXISTS "Authenticated can manage waitlist" ON waitlist;

-- Admin tables: authenticated users only
CREATE POLICY "Authenticated full access to app_users"
  ON app_users FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated full access to agents"
  ON agents FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated full access to settings"
  ON settings FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Public forms: anonymous insert, authenticated read/manage
CREATE POLICY "Anonymous can submit contacts"
  ON contacts FOR INSERT
  TO anon
  WITH CHECK (true);

CREATE POLICY "Authenticated can read contacts"
  ON contacts FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated can manage contacts"
  ON contacts FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated can delete contacts"
  ON contacts FOR DELETE
  TO authenticated
  USING (true);

CREATE POLICY "Anonymous can join waitlist"
  ON waitlist FOR INSERT
  TO anon
  WITH CHECK (true);

CREATE POLICY "Authenticated can read waitlist"
  ON waitlist FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated can manage waitlist"
  ON waitlist FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated can delete waitlist"
  ON waitlist FOR DELETE
  TO authenticated
  USING (true);

-- Also allow authenticated users to submit public forms when logged in
CREATE POLICY "Authenticated can submit contacts"
  ON contacts FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Authenticated can join waitlist"
  ON waitlist FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- ============================================================
-- Seed data: default settings row
-- ============================================================
INSERT INTO settings (workspace_name, default_language)
VALUES ('hiDeva Workspace', 'English')
ON CONFLICT (id) DO NOTHING;

-- Migration: Create profiles table with RLS
CREATE TABLE profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name TEXT,
  avatar_url TEXT,
  bio TEXT,
  city TEXT,
  category TEXT,
  price_from NUMERIC,
  video_url TEXT,
  whatsapp_number TEXT,
  available_urgent BOOLEAN DEFAULT FALSE,
  -- New client fields
  phone TEXT,
  company_name TEXT,
  client_bio TEXT,
  -- Creative fields
  username TEXT,
  skills JSONB,
  role TEXT
);

-- Enable RLS
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Policy: Users can only update their own profile
CREATE POLICY "Users can update own profile" ON profiles
  FOR ALL USING (auth.uid() = id);
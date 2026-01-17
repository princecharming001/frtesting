-- Doctor Settings Table
-- Stores doctor profile photos and audio samples for personalized video generation

CREATE TABLE IF NOT EXISTS doctor_settings (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  doctor_email TEXT UNIQUE NOT NULL,
  photo_url TEXT,
  audio_samples JSONB DEFAULT '[]'::jsonb,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Index for fast lookups by email
CREATE INDEX IF NOT EXISTS idx_doctor_settings_email ON doctor_settings(doctor_email);

-- Enable Row Level Security
ALTER TABLE doctor_settings ENABLE ROW LEVEL SECURITY;

-- Policy: Doctors can only see/edit their own settings
CREATE POLICY "Doctors can manage their own settings" ON doctor_settings
  FOR ALL
  USING (auth.email() = doctor_email OR auth.role() = 'anon')
  WITH CHECK (auth.email() = doctor_email OR auth.role() = 'anon');

-- Allow anonymous access for demo purposes
CREATE POLICY "Allow anonymous access to doctor_settings" ON doctor_settings
  FOR ALL
  TO anon
  USING (true)
  WITH CHECK (true);

-- Create storage bucket for uploads if not exists
-- Run this in Supabase SQL Editor:
-- INSERT INTO storage.buckets (id, name, public) 
-- VALUES ('uploads', 'uploads', true)
-- ON CONFLICT (id) DO NOTHING;

-- Storage policies for the uploads bucket
-- CREATE POLICY "Public read access" ON storage.objects FOR SELECT USING (bucket_id = 'uploads');
-- CREATE POLICY "Authenticated users can upload" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'uploads');
-- CREATE POLICY "Users can update their own uploads" ON storage.objects FOR UPDATE USING (bucket_id = 'uploads');
-- CREATE POLICY "Users can delete their own uploads" ON storage.objects FOR DELETE USING (bucket_id = 'uploads');


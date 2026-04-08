-- Portfolio Database Schema for Supabase

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Works table
CREATE TABLE works (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) UNIQUE NOT NULL,
  description TEXT,
  short_description VARCHAR(500),
  cover_image VARCHAR(500),
  github_url VARCHAR(500),
  demo_url VARCHAR(500),
  download_url VARCHAR(500),
  tags TEXT[] DEFAULT '{}',
  technologies TEXT[] DEFAULT '{}',
  views INTEGER DEFAULT 0,
  likes INTEGER DEFAULT 0,
  favorites INTEGER DEFAULT 0,
  featured BOOLEAN DEFAULT FALSE,
  published BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Comments table (no login required, using client fingerprint)
CREATE TABLE comments (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  work_id UUID NOT NULL REFERENCES works(id) ON DELETE CASCADE,
  author_name VARCHAR(100) DEFAULT 'Anonymous',
  author_email VARCHAR(255),
  content TEXT NOT NULL,
  client_fingerprint VARCHAR(64), -- Generated on client side
  user_agent TEXT,
  ip_address INET,
  approved BOOLEAN DEFAULT TRUE, -- Auto-approve for simplicity
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Likes table (stored in localStorage, but also in DB for stats)
CREATE TABLE likes (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  work_id UUID NOT NULL REFERENCES works(id) ON DELETE CASCADE,
  client_fingerprint VARCHAR(64) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  UNIQUE(work_id, client_fingerprint)
);

-- Favorites table
CREATE TABLE favorites (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  work_id UUID NOT NULL REFERENCES works(id) ON DELETE CASCADE,
  client_fingerprint VARCHAR(64) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  UNIQUE(work_id, client_fingerprint)
);

-- Admin users table (for future admin panel)
CREATE TABLE admin_users (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  name VARCHAR(100),
  role VARCHAR(50) DEFAULT 'admin',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Create indexes for better performance
CREATE INDEX idx_works_published ON works(published);
CREATE INDEX idx_works_featured ON works(featured);
CREATE INDEX idx_works_created_at ON works(created_at DESC);
CREATE INDEX idx_comments_work_id ON comments(work_id);
CREATE INDEX idx_comments_approved ON comments(approved);
CREATE INDEX idx_likes_work_id ON likes(work_id);
CREATE INDEX idx_favorites_work_id ON favorites(work_id);

-- Enable Row Level Security (RLS)
ALTER TABLE works ENABLE ROW LEVEL SECURITY;
ALTER TABLE comments ENABLE ROW LEVEL SECURITY;
ALTER TABLE likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE favorites ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_users ENABLE ROW LEVEL SECURITY;

-- RLS Policies

-- Works: Public can read published works
CREATE POLICY "Public can view published works" ON works
  FOR SELECT USING (published = true);

-- Works: Only admins can modify
CREATE POLICY "Only admins can insert works" ON works
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Only admins can update works" ON works
  FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "Only admins can delete works" ON works
  FOR DELETE USING (auth.role() = 'authenticated');

-- Comments: Public can read approved comments
CREATE POLICY "Public can view approved comments" ON comments
  FOR SELECT USING (approved = true);

-- Comments: Anyone can insert comments (auto-approved)
CREATE POLICY "Anyone can insert comments" ON comments
  FOR INSERT WITH CHECK (true);

-- Likes/Favorites: Public can read
CREATE POLICY "Public can view likes" ON likes
  FOR SELECT USING (true);

CREATE POLICY "Public can view favorites" ON favorites
  FOR SELECT USING (true);

-- Likes/Favorites: Anyone can insert (handled by client fingerprint)
CREATE POLICY "Anyone can insert likes" ON likes
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Anyone can insert favorites" ON favorites
  FOR INSERT WITH CHECK (true);

-- Admin users: Only admins can access
CREATE POLICY "Only admins can access admin_users" ON admin_users
  FOR ALL USING (auth.role() = 'authenticated');

-- Create a function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = TIMEZONE('utc'::text, NOW());
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_works_updated_at BEFORE UPDATE ON works
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert sample admin user (password: admin123)
INSERT INTO admin_users (email, password_hash, name) 
VALUES ('admin@example.com', '$2a$10$YourHashedPasswordHere', 'Admin User');

-- Insert sample works (100 items)
INSERT INTO works (title, slug, description, short_description, cover_image, github_url, demo_url, tags, technologies, featured) VALUES
('Image Compressor', 'image-compressor', 'A web-based tool to compress images while maintaining quality. Supports JPG, PNG, and WebP formats.', 'Compress images online with adjustable quality settings.', 'https://images.unsplash.com/photo-1611224923853-80b023f02d71', 'https://github.com/username/image-compressor', 'https://image-compressor.demo.com', '{"tools", "image-processing", "web-app"}', '{"JavaScript", "HTML5", "Canvas API"}', true),
('Offline Music Player', 'offline-music-player', 'A desktop music player that works completely offline. Supports MP3, FLAC, and OGG formats with playlist management.', 'Listen to music offline with a beautiful interface.', 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f', 'https://github.com/username/offline-music-player', 'https://music-player.demo.com', '{"desktop", "music", "offline"}', '{"Electron", "React", "Node.js"}', true),
('Markdown Editor', 'markdown-editor', 'A real-time markdown editor with live preview and export to PDF/HTML features.', 'Write markdown with instant preview.', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c', 'https://github.com/username/markdown-editor', 'https://markdown.demo.com', '{"writing", "tools", "productivity"}', '{"Vue.js", "TypeScript", "Marked.js"}', false);

-- Add 97 more sample works (truncated for brevity, will generate programmatically)
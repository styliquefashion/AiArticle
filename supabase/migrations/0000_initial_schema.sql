-- Users table (extends Supabase auth.users)
CREATE TABLE public.profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  full_name TEXT,
  bio TEXT,
  avatar_url TEXT,
  role TEXT DEFAULT 'user' CHECK (role IN ('user', 'author', 'admin')),
  articles_count INT DEFAULT 0,
  is_verified BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Personas table (AI author personas)
CREATE TABLE public.personas (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  bio TEXT,
  avatar_url TEXT,
  specialty TEXT,
  tone TEXT,
  language TEXT DEFAULT 'en',
  writing_style_guide TEXT,
  is_active BOOLEAN DEFAULT true
);

-- Articles table
CREATE TABLE public.articles (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  content TEXT NOT NULL,
  excerpt TEXT,
  featured_image TEXT,
  author_id UUID REFERENCES public.profiles(id),
  persona_id UUID REFERENCES public.personas(id),
  source TEXT DEFAULT 'ai' CHECK (source IN ('ai', 'manual', 'community')),
  status TEXT DEFAULT 'draft' CHECK (status IN ('draft', 'pending', 'published', 'rejected')),
  language TEXT DEFAULT 'en',
  category TEXT,
  tags TEXT[],
  meta_title TEXT,
  meta_description TEXT,
  schema_markup JSONB,
  keyword TEXT,
  word_count INT,
  plagiarism_score FLOAT,
  seo_score INT,
  views INT DEFAULT 0,
  clicks INT DEFAULT 0,
  impressions INT DEFAULT 0,
  ctr FLOAT DEFAULT 0,
  avg_position FLOAT,
  published_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Content queue (AI article pipeline)
CREATE TABLE public.content_queue (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  topic TEXT NOT NULL,
  keyword TEXT,
  source TEXT,
  content_type TEXT CHECK (content_type IN ('short', 'medium', 'long')),
  language TEXT DEFAULT 'en',
  persona_id UUID REFERENCES public.personas(id),
  status TEXT DEFAULT 'queued' CHECK (status IN ('queued', 'writing', 'done', 'failed')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Comments table
CREATE TABLE public.comments (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  article_id UUID REFERENCES public.articles(id) ON DELETE CASCADE,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  is_ai_reply BOOLEAN DEFAULT false,
  parent_id UUID REFERENCES public.comments(id) ON DELETE CASCADE,
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'flagged')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- SEO rankings table
CREATE TABLE public.seo_rankings (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  article_id UUID REFERENCES public.articles(id) ON DELETE CASCADE,
  keyword TEXT,
  position FLOAT,
  clicks INT,
  impressions INT,
  ctr FLOAT,
  recorded_at TIMESTAMPTZ DEFAULT NOW()
);

-- Email subscribers
CREATE TABLE public.subscribers (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  name TEXT,
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'unsubscribed')),
  language TEXT DEFAULT 'en',
  subscribed_at TIMESTAMPTZ DEFAULT NOW()
);

-- Row Level Security Policies

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.personas ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.content_queue ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.comments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.seo_rankings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.subscribers ENABLE ROW LEVEL SECURITY;


-- Profile Policies
CREATE POLICY "Public profiles are viewable by everyone." ON public.profiles
  FOR SELECT USING (true);

CREATE POLICY "Users can insert their own profile." ON public.profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update own profile." ON public.profiles
  FOR UPDATE USING (auth.uid() = id);

-- Personas Policies
CREATE POLICY "Personas are viewable by everyone." ON public.personas
  FOR SELECT USING (true);

CREATE POLICY "Admins manage personas." ON public.personas
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Article Policies
CREATE POLICY "Published articles are public" ON public.articles
  FOR SELECT USING (status = 'published');

CREATE POLICY "Users can manage their own articles" ON public.articles
  FOR ALL USING (auth.uid() = author_id);

CREATE POLICY "Users can view pending articles they submitted" ON public.articles
  FOR SELECT USING (auth.uid() = author_id AND status = 'pending');

CREATE POLICY "Admins have full access to articles" ON public.articles
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );


-- Comments Policies
CREATE POLICY "Approved comments are public" ON public.comments
  FOR SELECT USING (status = 'approved');
  
CREATE POLICY "Users can select their own pending comments" ON public.comments
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Authenticated users can create comments" ON public.comments
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own comments" ON public.comments
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own comments" ON public.comments
  FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Admins have full access to comments" ON public.comments
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Content Queue Policies (Admin only)
CREATE POLICY "Admins manage queue" ON public.content_queue
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- SEO Rankings Policies (Admin only)
CREATE POLICY "Admins view SEO data" ON public.seo_rankings
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Subscribers Policies
CREATE POLICY "Admins manage subscribers" ON public.subscribers
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

CREATE POLICY "Users can insert themselves to subscribers list" ON public.subscribers
  FOR INSERT WITH CHECK (true);

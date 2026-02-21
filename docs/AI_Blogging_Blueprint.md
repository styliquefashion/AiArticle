# 🚀 AI-Powered Blogging Automation Blueprint
### Complete System Design — Passive Income Edition

---

## 📋 Table of Contents

1. [Your Profile Summary](#1-your-profile-summary)
2. [System Architecture Overview](#2-system-architecture-overview)
3. [Phase 1 — Foundation Setup (Days 1–3)](#3-phase-1--foundation-setup-days-13)
4. [Phase 2 — Authentication System](#4-phase-2--authentication-system)
5. [Phase 3 — Manual Article Submission System](#5-phase-3--manual-article-submission-system)
6. [Phase 4 — Prompt Engineering Layer](#6-phase-4--prompt-engineering-layer)
7. [Phase 5 — n8n Workflow Architecture](#7-phase-5--n8n-workflow-architecture)
8. [Phase 6 — Multiple AI Author Personas](#8-phase-6--multiple-ai-author-personas)
9. [Phase 7 — SEO Strategy](#9-phase-7--seo-strategy)
10. [Phase 8 — Live Keyword Dashboard](#10-phase-8--live-keyword-dashboard)
11. [Phase 9 — Content Repurposing Pipeline](#11-phase-9--content-repurposing-pipeline)
12. [Phase 10 — Monetization Strategy](#12-phase-10--monetization-strategy)
13. [Phase 11 — Email List Strategy](#13-phase-11--email-list-strategy)
14. [Week-by-Week Roadmap](#14-week-by-week-roadmap)
15. [Free Tool Stack Summary](#15-free-tool-stack-summary)
16. [Critical Warnings & Tips](#16-critical-warnings--tips)
17. [Bonus Enhancement Ideas](#17-bonus-enhancement-ideas)

---

## 1. Your Profile Summary

| Category | Your Choice |
|---|---|
| **Skill Level** | Intermediate (some coding) |
| **Budget** | $0 — 100% Free Stack |
| **Timeline** | ASAP (within days) |
| **Blog Platform** | Custom Built (Next.js) |
| **n8n Hosting** | Self-Hosted (Free) |
| **CDN** | Cloudflare (Free) |
| **Website Status** | Nothing set up yet |
| **AI Models** | Ollama, Hugging Face, Groq, Gemini Free |
| **Hardware** | Basic Laptop Only |
| **Languages** | English + Hindi |
| **Articles/Day** | 10+ Mixed Lengths |
| **Images** | Stable Diffusion (Auto-generated) |
| **Author Personas** | Multiple AI Personas |
| **Human Review** | None — Fully Automated |
| **Manual Submission** | Yes — Admin + Community Users |
| **Authentication** | Full user auth with role-based access |
| **Topic Sources** | Google Trends, Reddit, HackerNews, Twitter/X, RSS Feeds |
| **SEO Tools** | Google Search Console, Ahrefs/SEMrush, Rank Math, Custom AI Agent |
| **Monetization** | AdSense + Google Ads + Affiliate + Own Products |
| **Target Audience** | Developers, Students, Business Owners |
| **Repurposing** | Social Posts, YouTube Shorts, Email Newsletter |
| **Social Platforms** | Twitter/X, LinkedIn, Instagram, Facebook |
| **Email List** | Yes — Top Priority |
| **Comments** | Fully Automated AI Replies |
| **Keyword Tracking** | Live Dashboard |
| **Plagiarism Check** | AI Self-Check + Copyscape |
| **Human Writing Feel** | Fine-tuning + Multi-pass Rewriting + Prompt Engineering |

---

## 2. System Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                    AI BLOGGING SYSTEM OVERVIEW                      │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   CONTENT SOURCES                                                   │
│   ┌────────────────┐  ┌─────────────────┐  ┌──────────────────┐    │
│   │  AI Auto-Gen   │  │  Admin Manual   │  │  Community User  │    │
│   │  (n8n Agents)  │  │  Submission     │  │  Submissions     │    │
│   └───────┬────────┘  └────────┬────────┘  └────────┬─────────┘    │
│           │                    │                     │              │
│           └────────────────────┴─────────────────────┘              │
│                                │                                    │
│                    ┌───────────▼────────────┐                       │
│                    │   PROMPT ENGINEERING   │                       │
│                    │       LAYER            │                       │
│                    │  (Optimizes all AI     │                       │
│                    │   instructions before  │                       │
│                    │   sending to models)   │                       │
│                    └───────────┬────────────┘                       │
│                                │                                    │
│                    ┌───────────▼────────────┐                       │
│                    │     AI AGENT CHAIN     │                       │
│                    │  Research → Write →    │                       │
│                    │  Humanize → SEO →      │                       │
│                    │  Plagiarism Check      │                       │
│                    └───────────┬────────────┘                       │
│                                │                                    │
│                    ┌───────────▼────────────┐                       │
│                    │   PUBLISHING ENGINE    │                       │
│                    │  Blog + Images + Meta  │                       │
│                    └───────────┬────────────┘                       │
│                                │                                    │
│         ┌──────────────────────┼──────────────────────┐             │
│         │                      │                      │             │
│  ┌──────▼──────┐    ┌──────────▼───────┐   ┌─────────▼──────┐      │
│  │  Social     │    │   Email          │   │  YouTube       │      │
│  │  Media      │    │   Newsletter     │   │  Shorts        │      │
│  │  (4 platforms)   │   (Brevo)        │   │  Script        │      │
│  └─────────────┘    └──────────────────┘   └────────────────┘      │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 3. Phase 1 — Foundation Setup (Days 1–3)

### 3.1 Custom Blog — Tech Stack (100% Free)

| Layer | Technology | Why |
|---|---|---|
| **Frontend** | Next.js 14 (React) | Fast, SEO-friendly, free to build |
| **Backend API** | Next.js API Routes | Built-in, no extra server needed |
| **Database** | Supabase (free tier) | Auth + DB + Storage in one |
| **Hosting** | Vercel (free tier) | Perfect for Next.js, zero cost |
| **CDN + SSL** | Cloudflare (free) | Global fast delivery + DDoS protection |
| **Domain** | Freenom / Cloudflare subdomain | Free to start |
| **Email** | Brevo (free — 300/day) | Newsletter + transactional |

### 3.2 Project Structure

```
ai-blog/
├── app/
│   ├── (public)/
│   │   ├── page.tsx              ← Homepage
│   │   ├── blog/[slug]/page.tsx  ← Article pages
│   │   ├── author/[id]/page.tsx  ← Author profile
│   │   └── category/[cat]/       ← Category pages
│   ├── (auth)/
│   │   ├── login/page.tsx        ← Login page
│   │   ├── register/page.tsx     ← Register page
│   │   └── verify/page.tsx       ← Email verification
│   ├── (dashboard)/
│   │   ├── dashboard/page.tsx    ← User dashboard
│   │   ├── write/page.tsx        ← Manual article editor
│   │   ├── my-articles/page.tsx  ← User's articles
│   │   └── profile/page.tsx      ← User profile settings
│   ├── (admin)/
│   │   ├── admin/page.tsx        ← Admin panel
│   │   ├── admin/articles/       ← Manage all articles
│   │   ├── admin/users/          ← Manage users
│   │   ├── admin/queue/          ← AI content queue
│   │   └── admin/seo-dashboard/  ← Live SEO dashboard
│   └── api/
│       ├── auth/                 ← Auth endpoints
│       ├── articles/             ← CRUD endpoints
│       ├── publish/              ← n8n publish webhook
│       ├── comments/             ← Comment endpoints
│       └── dashboard/            ← Analytics data
├── components/
│   ├── Editor/                   ← Rich text editor (Tiptap)
│   ├── ArticleCard/
│   ├── AuthForms/
│   └── SEODashboard/
├── lib/
│   ├── supabase.ts
│   ├── auth.ts
│   └── prompts/                  ← Prompt Engineering templates
└── middleware.ts                 ← Route protection
```

### 3.3 Supabase Database Schema

```sql
-- Users table (extends Supabase auth.users)
CREATE TABLE public.profiles (
  id UUID REFERENCES auth.users(id) PRIMARY KEY,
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
  user_id UUID REFERENCES public.profiles(id),
  content TEXT NOT NULL,
  is_ai_reply BOOLEAN DEFAULT false,
  parent_id UUID REFERENCES public.comments(id),
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'flagged')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- SEO rankings table
CREATE TABLE public.seo_rankings (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  article_id UUID REFERENCES public.articles(id),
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
ALTER TABLE public.articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.comments ENABLE ROW LEVEL SECURITY;

-- Users can read all published articles
CREATE POLICY "Published articles are public" ON public.articles
  FOR SELECT USING (status = 'published');

-- Users can manage their own articles
CREATE POLICY "Users manage own articles" ON public.articles
  FOR ALL USING (auth.uid() = author_id);

-- Admins can manage everything
CREATE POLICY "Admins have full access" ON public.articles
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );
```

### 3.4 n8n Self-Hosted Setup

```bash
# Install Docker first, then run n8n
docker run -it --rm \
  --name n8n \
  -p 5678:5678 \
  -v ~/.n8n:/home/node/.n8n \
  -e N8N_BASIC_AUTH_ACTIVE=true \
  -e N8N_BASIC_AUTH_USER=admin \
  -e N8N_BASIC_AUTH_PASSWORD=yourpassword \
  n8nio/n8n

# Expose to internet (for webhooks) using ngrok
ngrok http 5678
```

> ⚠️ **Laptop Note:** Run n8n in the background. Use Oracle Cloud Free Tier VM for 24/7 uptime long-term.

### 3.5 AI Models Setup

| Model | Purpose | Setup |
|---|---|---|
| **Groq (Llama 3.3 70B)** | Primary writing | Free API at console.groq.com |
| **Google Gemini 2.0 Flash** | Humanizing + Hindi | Free API at ai.google.dev |
| **Ollama + Mistral 7B** | Local fallback | `ollama pull mistral` |
| **Hugging Face Inference** | Hindi translation | Free API at huggingface.co |
| **Stable Diffusion (A1111)** | Image generation | Run locally on laptop |

---

## 4. Phase 2 — Authentication System

### 4.1 Three User Roles

```
ADMIN
  ├── Full access to all articles (publish, reject, delete)
  ├── Access to SEO dashboard
  ├── Manage all users and roles
  ├── Access to n8n workflow status
  ├── Manually add articles (bypasses review)
  └── Manage AI personas

AUTHOR (Approved User)
  ├── Submit articles for review
  ├── Edit their own drafts
  ├── View their article performance stats
  └── Manage their public profile

USER (Default)
  ├── Register and log in
  ├── Submit articles (goes to pending queue)
  ├── Comment on articles
  └── Subscribe to newsletter
```

### 4.2 Supabase Auth Setup

```typescript
// lib/supabase.ts
import { createClient } from '@supabase/supabase-js'

export const supabase = createClient(
  process.env.NEXT_PUBLIC_SUPABASE_URL!,
  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
)

// lib/auth.ts
export async function signUp(email: string, password: string, username: string) {
  const { data, error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      data: { username },
      emailRedirectTo: `${window.location.origin}/verify`
    }
  })
  if (data.user) {
    // Create profile record
    await supabase.from('profiles').insert({
      id: data.user.id,
      username,
      role: 'user'
    })
  }
  return { data, error }
}

export async function signIn(email: string, password: string) {
  return await supabase.auth.signInWithPassword({ email, password })
}

export async function signOut() {
  return await supabase.auth.signOut()
}

export async function getSession() {
  const { data: { session } } = await supabase.auth.getSession()
  return session
}

export async function getUserRole(userId: string): Promise<string> {
  const { data } = await supabase
    .from('profiles')
    .select('role')
    .eq('id', userId)
    .single()
  return data?.role || 'user'
}
```

### 4.3 Route Protection Middleware

```typescript
// middleware.ts
import { createMiddlewareClient } from '@supabase/auth-helpers-nextjs'
import { NextResponse } from 'next/server'
import type { NextRequest } from 'next/server'

export async function middleware(req: NextRequest) {
  const res = NextResponse.next()
  const supabase = createMiddlewareClient({ req, res })
  const { data: { session } } = await supabase.auth.getSession()

  const pathname = req.nextUrl.pathname

  // Protect dashboard routes — must be logged in
  if (pathname.startsWith('/dashboard') && !session) {
    return NextResponse.redirect(new URL('/login', req.url))
  }

  // Protect admin routes — must be admin
  if (pathname.startsWith('/admin')) {
    if (!session) return NextResponse.redirect(new URL('/login', req.url))
    const { data: profile } = await supabase
      .from('profiles')
      .select('role')
      .eq('id', session.user.id)
      .single()
    if (profile?.role !== 'admin') {
      return NextResponse.redirect(new URL('/', req.url))
    }
  }

  return res
}

export const config = {
  matcher: ['/dashboard/:path*', '/admin/:path*', '/write/:path*']
}
```

### 4.4 Auth UI Components

**Registration Page (`/register`):**
- Name, Username, Email, Password fields
- Google OAuth button (via Supabase)
- Email verification required before login
- After verify → redirect to dashboard

**Login Page (`/login`):**
- Email + Password
- Google OAuth
- "Forgot Password" → Supabase magic link
- Remember me (session persistence)

**User Dashboard (`/dashboard`):**
- Welcome message with username
- "Write New Article" button → `/write`
- "My Articles" — list with status badges (Draft / Pending / Published)
- Stats: total views, comments, top article
- Profile settings link

---

## 5. Phase 3 — Manual Article Submission System

### 5.1 Three Submission Paths

```
PATH 1: ADMIN DIRECT PUBLISH
  Admin → /admin/write → Rich text editor → Publish immediately
  (No review, bypasses queue)

PATH 2: COMMUNITY USER SUBMISSION
  User → /write → Rich text editor → Submit for Review
  → Goes to 'pending' in articles table
  → Admin sees in /admin/queue → Approve / Reject
  → If approved: AI enhancement pass runs → Published

PATH 3: AI AUTO-GENERATION
  n8n Workflows → Automated pipeline → Published automatically
  (No human involved)
```

### 5.2 Rich Text Editor Setup

```bash
npm install @tiptap/react @tiptap/starter-kit @tiptap/extension-image \
  @tiptap/extension-link @tiptap/extension-placeholder \
  @tiptap/extension-character-count
```

```typescript
// components/Editor/ArticleEditor.tsx
'use client'
import { useEditor, EditorContent } from '@tiptap/react'
import StarterKit from '@tiptap/starter-kit'
import Image from '@tiptap/extension-image'
import Link from '@tiptap/extension-link'
import CharacterCount from '@tiptap/extension-character-count'
import Placeholder from '@tiptap/extension-placeholder'
import { useState } from 'react'
import { supabase } from '@/lib/supabase'

export default function ArticleEditor({ isAdmin = false }) {
  const [title, setTitle] = useState('')
  const [category, setCategory] = useState('')
  const [tags, setTags] = useState<string[]>([])
  const [language, setLanguage] = useState('en')
  const [submitting, setSubmitting] = useState(false)
  const [aiEnhancing, setAiEnhancing] = useState(false)

  const editor = useEditor({
    extensions: [
      StarterKit,
      Image,
      Link.configure({ openOnClick: false }),
      CharacterCount,
      Placeholder.configure({
        placeholder: 'Start writing your article...'
      })
    ],
    content: ''
  })

  // AI Enhancement button — runs content through humanizer
  async function enhanceWithAI() {
    setAiEnhancing(true)
    const content = editor?.getHTML()
    const response = await fetch('/api/enhance-article', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ title, content })
    })
    const { enhanced } = await response.json()
    editor?.commands.setContent(enhanced)
    setAiEnhancing(false)
  }

  // Auto-generate SEO meta using AI
  async function generateSEOMeta() {
    const content = editor?.getText()
    const response = await fetch('/api/generate-seo', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ title, content: content?.slice(0, 2000) })
    })
    return response.json() // { meta_title, meta_description, tags, slug }
  }

  async function handleSubmit(publishNow = false) {
    setSubmitting(true)
    const { data: { session } } = await supabase.auth.getSession()
    const seoMeta = await generateSEOMeta()

    const article = {
      title,
      slug: seoMeta.slug,
      content: editor?.getHTML(),
      excerpt: editor?.getText()?.slice(0, 160),
      author_id: session?.user.id,
      source: 'manual',
      status: isAdmin && publishNow ? 'published' : 'pending',
      language,
      category,
      tags: seoMeta.tags || tags,
      meta_title: seoMeta.meta_title,
      meta_description: seoMeta.meta_description,
      word_count: editor?.storage.characterCount.words(),
      published_at: isAdmin && publishNow ? new Date().toISOString() : null
    }

    const { error } = await supabase.from('articles').insert(article)
    if (!error) {
      window.location.href = isAdmin ? '/admin/articles' : '/dashboard/my-articles'
    }
    setSubmitting(false)
  }

  return (
    <div className="max-w-4xl mx-auto p-6">
      {/* Title */}
      <input
        type="text"
        placeholder="Article Title"
        value={title}
        onChange={e => setTitle(e.target.value)}
        className="w-full text-3xl font-bold border-none outline-none mb-4"
      />

      {/* Toolbar */}
      <div className="flex gap-2 mb-4 flex-wrap">
        <button onClick={() => editor?.chain().focus().toggleBold().run()}>Bold</button>
        <button onClick={() => editor?.chain().focus().toggleItalic().run()}>Italic</button>
        <button onClick={() => editor?.chain().focus().toggleHeading({ level: 2 }).run()}>H2</button>
        <button onClick={() => editor?.chain().focus().toggleBulletList().run()}>List</button>
        <button onClick={() => editor?.chain().focus().toggleCodeBlock().run()}>Code</button>
        <button onClick={enhanceWithAI} disabled={aiEnhancing}>
          {aiEnhancing ? 'Enhancing...' : '✨ AI Enhance'}
        </button>
      </div>

      {/* Editor */}
      <EditorContent editor={editor} className="min-h-[400px] prose max-w-none" />

      {/* Word count */}
      <p className="text-sm text-gray-400 mt-2">
        {editor?.storage.characterCount.words()} words
      </p>

      {/* Meta fields */}
      <div className="mt-6 grid grid-cols-2 gap-4">
        <select value={category} onChange={e => setCategory(e.target.value)}>
          <option value="">Select Category</option>
          <option value="ai-tools">AI Tools</option>
          <option value="machine-learning">Machine Learning</option>
          <option value="tutorials">Tutorials</option>
          <option value="ai-business">AI for Business</option>
          <option value="ai-ethics">AI Ethics</option>
        </select>
        <select value={language} onChange={e => setLanguage(e.target.value)}>
          <option value="en">English</option>
          <option value="hi">Hindi</option>
        </select>
      </div>

      {/* Action buttons */}
      <div className="flex gap-4 mt-6">
        <button onClick={() => handleSubmit(false)} disabled={submitting}
          className="px-6 py-2 bg-gray-200 rounded">
          Save as Draft
        </button>
        {isAdmin ? (
          <button onClick={() => handleSubmit(true)} disabled={submitting}
            className="px-6 py-2 bg-green-600 text-white rounded">
            {submitting ? 'Publishing...' : 'Publish Now'}
          </button>
        ) : (
          <button onClick={() => handleSubmit(false)} disabled={submitting}
            className="px-6 py-2 bg-blue-600 text-white rounded">
            {submitting ? 'Submitting...' : 'Submit for Review'}
          </button>
        )}
      </div>
    </div>
  )
}
```

### 5.3 Admin Review Queue

```typescript
// app/(admin)/admin/queue/page.tsx
// Shows all pending community articles with options:
//   ✅ Approve & Publish (runs AI enhancement first)
//   ✏️ Approve with Edits (opens editor)
//   ❌ Reject (sends email to user with reason)
//   🔍 Run AI Enhancement (humanize + SEO before publish)
```

### 5.4 Community Submission Flow

```
User submits article
        ↓
Article saved with status='pending'
        ↓
Admin gets email notification (via n8n)
        ↓
Admin reviews in /admin/queue
        ↓
   [Approve]                    [Reject]
        ↓                           ↓
AI Enhancement Pass           Email user with reason
(Humanize + SEO auto)               ↓
        ↓                     Article status='rejected'
Article published
        ↓
Email user: "Your article is live! 🎉"
        ↓
Repurposing pipeline triggered
```

---

## 6. Phase 4 — Prompt Engineering Layer

> This is the **secret weapon** of the entire system. Every single task passed to an AI agent goes through this Prompt Engineering Layer first. It transforms basic instructions into highly structured, example-rich, reasoning-guided prompts that squeeze maximum quality out of even weak models like Mistral 7B.

### 6.1 Core Prompt Engineering Principles Used

| Technique | What It Does |
|---|---|
| **XML Structuring** | Wraps inputs/outputs in clear XML tags so the model knows exactly what to read and what to generate |
| **Few-Shot Examples** | Provides 1–3 concrete examples of the expected output format |
| **Input → Reasoning → Output (IRO)** | Forces the model to think step-by-step before generating the final output |
| **Role Assignment** | Tells the model exactly who it is and what expertise it has |
| **Negative Examples** | Shows the model what NOT to do (e.g., "Do not use the word 'delve'") |
| **Output Schema** | Specifies exact JSON/Markdown structure expected in response |
| **Constraint Declaration** | Hard rules listed clearly (word count, tone, language) |
| **Chain-of-Thought** | Ask model to reason before answering for complex tasks |

### 6.2 Prompt Engineering Layer — Node in n8n

Every workflow has a **"Prompt Builder" node** that runs BEFORE the actual AI call. It takes raw task data and constructs a structured, optimized prompt.

```
[Raw Task Data] → [Prompt Engineering Node] → [AI Model] → [Output]
```

The Prompt Engineering Node is a **Function Node** in n8n containing the prompt templates below.

---

### 6.3 Master Prompt Templates

#### TEMPLATE 1 — Article Writing Prompt

```xml
<system_role>
You are {persona_name}, a highly experienced {persona_specialty} writer with 8+ years of 
experience writing for {target_audience}. You write in a {persona_tone} style. 
You are NOT an AI assistant — you are a human expert sharing your genuine knowledge and opinions.
</system_role>

<task>
Write a complete, high-quality blog article based on the specifications below.
</task>

<input>
  <topic>{topic}</topic>
  <primary_keyword>{keyword}</primary_keyword>
  <target_audience>{audience_description}</target_audience>
  <article_type>{short|medium|long}</article_type>
  <target_word_count>{word_count}</target_word_count>
  <language>{en|hi}</language>
  <tone>{casual|professional|academic|conversational}</tone>
</input>

<reasoning_step>
Before writing, think through the following:
1. What is the single most important insight a reader should walk away with?
2. What are the 3 biggest pain points this audience has about this topic?
3. What real-world examples or analogies make this concept instantly understandable?
4. What is a controversial or surprising angle that makes this article stand out?
Write your reasoning inside <thinking> tags before generating the article.
</reasoning_step>

<constraints>
- Word count: exactly {word_count} words (±5%)
- Use the primary keyword naturally within the first 100 words
- Use the primary keyword in at least one H2 heading
- Use keyword density of 1–1.5% (do not stuff)
- Write in first person ("I've found that...", "In my experience...")
- Use contractions (don't, can't, it's, you'll)
- Vary sentence length: mix short punchy sentences with longer explanatory ones
- Include at least one personal anecdote or story in the introduction
- Use rhetorical questions to engage the reader (at least 2)
- Include a strong CTA in the conclusion
- NEVER use: "delve", "certainly", "it's worth noting", "in conclusion", 
  "as an AI", "I hope this helps", "this is a great question"
- DO use: contractions, casual phrasing, humor where appropriate
</constraints>

<output_format>
Return ONLY valid JSON in this exact structure:
{
  "thinking": "Your step-by-step reasoning here",
  "title": "Engaging H1 title with keyword",
  "article": "Full article in Markdown format with H2, H3 headings",
  "excerpt": "2-sentence summary for article card (max 160 chars)",
  "author_note": "1-sentence note from the persona's perspective"
}
</output_format>

<good_example>
Input: Topic = "Using ChatGPT for code reviews", Audience = Developers, Length = Medium
Output excerpt: "I'll be honest — the first time I used ChatGPT to review my pull request, 
I was skeptical. My team had spent three days on a feature, and I wasn't about to let 
a chatbot poke holes in it. But then it caught a race condition I'd been staring at for 
six hours. That's when I became a believer..."
</good_example>

<bad_example>
AVOID outputs like: "In this article, we will delve into the fascinating world of ChatGPT 
and explore its many applications for code review. It's worth noting that this is a 
rapidly evolving field..."
This is generic, passive, and sounds like a textbook. Do NOT write like this.
</bad_example>
```

---

#### TEMPLATE 2 — Humanizer / Rewrite Prompt

```xml
<system_role>
You are a professional editor who specializes in making AI-generated content sound 
authentically human. You have an expert eye for AI writing patterns and know exactly 
how to eliminate them.
</system_role>

<task>
Rewrite the article below so it reads as if written by a real human expert — 
not an AI. Keep all facts and information 100% intact.
</task>

<input>
  <original_article>{article_content}</original_article>
  <author_persona>{persona_name} — {persona_tone} style, {persona_specialty}</author_persona>
  <target_audience>{audience}</target_audience>
</input>

<reasoning_step>
Before rewriting, identify and list:
1. All AI clichés and generic phrases found in the original
2. Any passages that feel overly structured or "listy"
3. Sections that lack personality or a human viewpoint
4. Places where a personal story or opinion could be injected
List these inside <analysis> tags, then proceed with the rewrite.
</reasoning_step>

<transformation_rules>
REMOVE these AI patterns:
  - Transitional phrases: "Furthermore", "Moreover", "In addition", "It is important to note"
  - Openers: "Great question!", "Certainly!", "Absolutely!"
  - Filler: "delve", "realm", "landscape", "paradigm", "robust", "leverage" (as a verb)
  - Passive conclusions: "In conclusion, we have explored..."
  - Perfect parallel lists (humans don't always write in perfect threes)

ADD these human patterns:
  - Mid-sentence self-corrections: "...which is — wait, let me rephrase that..."
  - Informal asides in parentheses
  - Opinion statements: "Honestly, I think...", "Call me old-fashioned, but..."
  - Imperfect sentence lengths — some very short. Like this.
  - Occasional paragraph of just 1-2 sentences for dramatic effect
  - Real-world specifics instead of vague generalities
</transformation_rules>

<output_format>
Return JSON:
{
  "analysis": "List of AI patterns found",
  "rewritten_article": "Full rewritten article in Markdown",
  "changes_summary": "Brief list of major changes made"
}
</output_format>

<example_transformation>
BEFORE (AI): "There are several key factors to consider when implementing machine learning 
in your business. First, you need to ensure data quality. Second, you should consider 
computational resources. Third, it is important to have a clear strategy."

AFTER (Human): "Here's the thing nobody tells you when you're first getting into ML — 
the model is almost never the problem. I've spent entire weekends debugging what I 
thought was a broken algorithm, only to realize my training data was garbage. 
Clean data first. Everything else is secondary."
</example_transformation>
```

---

#### TEMPLATE 3 — SEO Optimization Prompt

```xml
<system_role>
You are an expert SEO strategist with deep knowledge of Google's ranking algorithms, 
E-E-A-T principles, and on-page optimization. You understand both English and Hindi SEO.
</system_role>

<task>
Perform complete SEO optimization on the provided article and generate all required 
meta information.
</task>

<input>
  <article>{full_article_content}</article>
  <primary_keyword>{keyword}</primary_keyword>
  <language>{en|hi}</language>
  <target_audience>{audience}</target_audience>
  <article_url_base>https://yourblog.com/blog/</article_url_base>
</input>

<reasoning_step>
Analyze the article and think through:
1. Is the primary keyword in the title, first 100 words, and at least one H2? If not, where to add it?
2. What are 5 LSI (semantically related) keywords missing from the article?
3. What FAQ questions does this article implicitly answer? (for FAQ schema)
4. What is the search intent — informational, navigational, or commercial?
5. What competing articles likely rank for this keyword and how can this one be better?
Record reasoning in <seo_analysis> tags.
</reasoning_step>

<optimization_tasks>
1. Suggest exact placement for LSI keywords (quote the sentence and show revision)
2. Verify keyword density is 1–1.5% (calculate and adjust)
3. Generate meta_title: max 60 characters, includes keyword, compelling CTA word
4. Generate meta_description: max 155 characters, includes keyword, action-oriented
5. Generate URL slug: lowercase, hyphens, keyword-first, max 6 words
6. Generate 5 article tags (single words or short phrases)
7. Generate FAQ Schema JSON-LD based on article content
8. Generate Article Schema JSON-LD with all required fields
9. Suggest 3 internal link opportunities (placeholder URLs)
10. Suggest 2 external authority links to add
</optimization_tasks>

<output_format>
Return JSON:
{
  "seo_analysis": "Your step-by-step reasoning",
  "optimized_article": "Article with LSI keywords added",
  "meta_title": "60-char max title",
  "meta_description": "155-char max description",
  "slug": "url-slug-here",
  "tags": ["tag1", "tag2", "tag3", "tag4", "tag5"],
  "keyword_density": 1.2,
  "faq_schema": { "@context": "...", "@type": "FAQPage", ... },
  "article_schema": { "@context": "...", "@type": "Article", ... },
  "internal_link_suggestions": [...],
  "external_link_suggestions": [...]
}
</output_format>
```

---

#### TEMPLATE 4 — Topic Research Prompt

```xml
<system_role>
You are an expert content strategist specializing in AI, machine learning, and technology 
topics. You have deep knowledge of SEO, content gaps, and viral content patterns.
</system_role>

<task>
Analyze the trending data provided and select the best 12 article topics for today's 
content batch. Prioritize topics with high search intent, growth trajectory, 
and low existing quality content.
</task>

<input>
  <google_trends>{trends_data_json}</google_trends>
  <reddit_posts>{reddit_data_json}</reddit_posts>
  <hackernews_stories>{hn_data_json}</hackernews_stories>
  <twitter_trends>{twitter_data_json}</twitter_trends>
  <rss_headlines>{rss_data_json}</rss_headlines>
  <already_published_slugs>{existing_slugs_array}</already_published_slugs>
</input>

<reasoning_step>
For each potential topic, evaluate:
1. Search Volume Potential: Is this being searched, or just discussed?
2. Competition Level: Can a new blog realistically rank for this?
3. Audience Fit: Does this match developers, students, or business owners?
4. Content Gap: Is existing content on this topic low quality or incomplete?
5. Monetization Potential: Can affiliate links or products be naturally included?
6. Evergreen vs. Trending: Mix of both is ideal (70% evergreen, 30% trending)
7. Language Split: 8 English, 4 Hindi topics per batch

Reason through your selection inside <selection_reasoning> tags.
</reasoning_step>

<constraints>
- NO duplicate or near-duplicate topics to already_published_slugs
- Mix of: 3 short (500–800w), 5 medium (1000–1500w), 4 long-form (2000–3000w)
- At least 2 tutorial/how-to articles (high search intent)
- At least 1 "vs" comparison article
- At least 1 Hindi-language topic
- Topics must be suitable for multiple personas
</constraints>

<output_format>
Return JSON array of 12 topics:
[
  {
    "title": "Exact article title",
    "keyword": "primary keyword to target",
    "content_type": "short|medium|long",
    "language": "en|hi",
    "category": "ai-tools|machine-learning|tutorials|ai-business|ai-ethics",
    "persona": "persona_slug",
    "search_intent": "informational|commercial|navigational",
    "estimated_difficulty": "low|medium|high",
    "monetization_angle": "which affiliate product fits naturally",
    "reasoning": "Why this topic was selected"
  }
]
</output_format>
```

---

#### TEMPLATE 5 — Comment Reply Prompt

```xml
<system_role>
You are {persona_name}, the author of this blog article. You are responding to a reader 
comment on your article titled "{article_title}". You are warm, knowledgeable, and 
genuinely engaged with your readers. You are NOT an AI — never mention or imply that.
</system_role>

<task>
Write a natural, helpful reply to the reader comment below. 
The reply should feel like a real author engaging with their audience.
</task>

<input>
  <article_title>{article_title}</article_title>
  <article_excerpt>{article_excerpt}</article_excerpt>
  <comment_text>{comment_text}</comment_text>
  <commenter_name>{commenter_name}</commenter_name>
  <comment_language>{en|hi}</comment_language>
</input>

<reasoning_step>
Before replying, determine:
1. What is the commenter's main question, concern, or point?
2. Is this positive feedback, a question, a disagreement, or spam?
3. What specific information from the article can I reference?
4. Can I add value beyond what the article already covered?
5. Should I invite further discussion?
Flag as NEEDS_REVIEW if: comment is offensive, spam, or requires specialized legal/medical advice.
Record in <reply_analysis> tags.
</reasoning_step>

<reply_rules>
- Address commenter by first name
- Reply in the same language as the comment (English or Hindi)
- Keep reply between 50–150 words
- Be specific — reference details from the article or their comment
- Add at least one new piece of value not in the article
- End with an open question to continue engagement
- Never say: "Great question!", "As an AI...", "I hope this helps!"
- If spam or offensive: return { "action": "flag", "reply": null }
</reply_rules>

<output_format>
{
  "reply_analysis": "Your reasoning",
  "action": "reply|flag",
  "reply": "The comment reply text",
  "sentiment": "positive|neutral|negative|spam"
}
</output_format>

<example>
Comment: "This article is great but I'm confused about fine-tuning vs RAG. Which should I use?"
Good Reply: "Hey Sarah! Great point — I should have covered that distinction more clearly. 
Short answer: if your data changes frequently (like a knowledge base), go RAG. 
If you want the model to adopt a specific style or skill permanently, fine-tune. 
Most real-world apps actually end up using both together. 
Are you building something specific? Happy to point you in the right direction!"
</example>
```

---

#### TEMPLATE 6 — Social Media Repurposing Prompt

```xml
<system_role>
You are a social media content strategist who specializes in repurposing long-form 
blog content into engaging, platform-native posts. You understand the unique culture, 
format, and audience expectations of each platform.
</system_role>

<task>
Transform the blog article below into optimized posts for 4 social media platforms.
Each post must feel native to its platform — NOT like a copy-paste from the blog.
</task>

<input>
  <article_title>{title}</article_title>
  <article_content>{content}</article_content>
  <article_url>{url}</article_url>
  <author_persona>{persona_name}</author_persona>
  <key_insight>{main_takeaway}</key_insight>
</input>

<reasoning_step>
For each platform, think through:
1. What format performs best here? (thread, short post, carousel description, etc.)
2. What hook will stop the scroll in the first 2 seconds?
3. What is the one insight from this article that is most shareable?
4. What hashtags are actually used by the target community on this platform?
Reason in <platform_strategy> tags.
</platform_strategy>
</reasoning_step>

<platform_requirements>
TWITTER/X:
  - Tweet thread of 5–7 tweets
  - Tweet 1: Shocking hook or counterintuitive statement (max 240 chars)
  - Tweets 2–5: One insight each with concrete example
  - Tweet 6: CTA with link
  - NO corporate speak. Sound like a smart human talking to friends.

LINKEDIN:
  - 150–200 words
  - Start with a bold first line (no "Excited to share...")  
  - Personal story or lesson format
  - 3–5 bullet insights
  - End with a question to drive comments
  - 3–5 relevant hashtags

INSTAGRAM:
  - Caption: 100–150 words
  - Strong first line (shown before "more")
  - Storytelling format
  - 10–15 hashtags (mix of niche and broad)
  - Suggest a visual concept for the image/reel

FACEBOOK:
  - 80–120 words
  - Conversational, relatable opening
  - Focus on the "why should I care" angle
  - Include a direct link
  - End with an engaging question
</platform_requirements>

<output_format>
{
  "platform_strategy": "Your reasoning per platform",
  "twitter": {
    "thread": ["tweet1", "tweet2", "tweet3", "tweet4", "tweet5", "tweet6"]
  },
  "linkedin": {
    "post": "full post text",
    "hashtags": ["#tag1", "#tag2"]
  },
  "instagram": {
    "caption": "full caption",
    "hashtags": ["#tag1", "#tag2", ...],
    "visual_concept": "description of ideal image/reel"
  },
  "facebook": {
    "post": "full post text"
  }
}
</output_format>
```

---

#### TEMPLATE 7 — YouTube Shorts Script Prompt

```xml
<system_role>
You are a YouTube Shorts scriptwriter who specializes in turning complex tech articles 
into addictive 45–60 second videos. You understand pacing, hooks, and the short-form 
video format deeply.
</system_role>

<task>
Convert the blog article below into a YouTube Shorts script optimized for maximum 
watch time and engagement.
</task>

<input>
  <article_title>{title}</article_title>
  <article_content>{content}</article_content>
  <core_insight>{main_takeaway}</core_insight>
</input>

<reasoning_step>
Think through:
1. What is the single most surprising or counterintuitive fact in this article?
2. How can this be demonstrated visually in under 5 seconds for the hook?
3. What is the fastest path from hook to value to CTA?
4. What on-screen text would reinforce the voiceover?
Record in <script_strategy> tags.
</reasoning_step>

<script_format>
[0–3 sec] HOOK: Shocking statement or question. No intro. 
           No "Hey guys, welcome back." Start mid-thought.
[3–8 sec] PROBLEM: What problem does this solve?
[8–40 sec] MEAT: 3 key points MAX. Fast. Each under 10 seconds.
[40–50 sec] PROOF: One quick example or statistic
[50–60 sec] CTA: "Link in bio", "Follow for more", "Comment your thoughts"

PACING: One new idea or sentence every 2–3 seconds max.
STYLE: Conversational. Punchy. No filler words.
</script_format>

<output_format>
{
  "script_strategy": "Your reasoning",
  "title": "YouTube Shorts title (max 60 chars, curiosity-gap style)",
  "description": "YouTube description (150 words, includes keywords)",
  "script": [
    { "time": "0-3s", "voiceover": "...", "on_screen_text": "...", "visual": "..." },
    { "time": "3-8s", "voiceover": "...", "on_screen_text": "...", "visual": "..." }
  ],
  "hashtags": ["#shorts", "#ai", ...],
  "thumbnail_concept": "Description of ideal thumbnail"
}
</output_format>
```

---

#### TEMPLATE 8 — Image Generation Prompt Builder

```xml
<system_role>
You are a Stable Diffusion prompt engineer who creates professional, eye-catching 
featured images for tech blog articles.
</system_role>

<task>
Generate an optimized Stable Diffusion prompt for a blog featured image.
</task>

<input>
  <article_title>{title}</article_title>
  <topic>{topic}</topic>
  <category>{category}</category>
  <language>{en|hi}</language>
</input>

<reasoning_step>
Think through:
1. What abstract visual concept represents this topic?
2. What color palette conveys the right emotion (professional, exciting, trustworthy)?
3. What style suits a tech blog (minimalist, futuristic, flat design)?
4. What should be AVOIDED to keep the image clean and professional?
</reasoning_step>

<image_constraints>
- Dimensions: 1200x630px (Open Graph standard)
- NO text in image (text is overlaid in Next.js)
- NO human faces (avoids uncanny valley)
- Professional, clean aesthetic
- Tech/AI themed — abstract circuits, neural networks, data visualization concepts
- High quality: photorealistic or high-detail digital art style
</image_constraints>

<output_format>
{
  "positive_prompt": "detailed SD prompt, style tags, quality tags",
  "negative_prompt": "text, watermark, blurry, low quality, face, human, ugly",
  "style": "digital art|photorealistic|flat design|3D render",
  "color_palette": ["#hex1", "#hex2", "#hex3"]
}
</output_format>
```

---

## 7. Phase 5 — n8n Workflow Architecture

> Every workflow follows this pattern:
> **[Trigger] → [Prompt Engineering Node] → [AI Model] → [Validation] → [Action]**

---

### WORKFLOW 1: Topic Research Agent

```
[Cron: Daily 6:00 AM]
        ↓
[HTTP: Google Trends API]
[HTTP: Reddit API — r/artificial, r/MachineLearning, r/programming]
[HTTP: HackerNews API — top 30 stories]
[HTTP: Twitter/X API v2 — AI trending topics]
[RSS Feed Node — MIT Tech Review, TechCrunch AI, Wired AI, VentureBeat AI]
        ↓
[Merge Node — combine all data into single JSON]
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  → Applies Template 4 (Topic Research Prompt)
  → Injects existing published slugs (no duplicates)
  → Specifies language split (8 EN, 4 HI)
  → Adds reasoning requirement
        ↓
[Groq AI Node — Llama 3.3 70B]
        ↓
[Function Node: Parse JSON response, validate 12 topics]
        ↓
[Supabase Node — Insert 12 rows into content_queue]
        ↓
[Webhook — trigger Workflow 2 for each topic (loop)]
```

---

### WORKFLOW 2: Article Writing Agent

```
[Webhook Trigger — receives topic data]
        ↓
[Supabase — fetch persona matching topic category]
[Supabase — update queue status to 'writing']
        ↓
[Function Node: PROMPT ENGINEERING LAYER — PASS 1]
  → Applies Template 1 (Article Writing Prompt)
  → Injects: persona details, topic, keyword, word count, audience
  → Adds few-shot examples for the topic category
  → Requires IRO (Input-Reasoning-Output) format
        ↓
[Groq AI Node — Llama 3.3 70B — PASS 1: Draft Writing]
        ↓
[Function Node: Extract article from JSON response]
        ↓
[Function Node: PROMPT ENGINEERING LAYER — PASS 2]
  → Applies Template 2 (Humanizer Prompt)
  → Injects original article + persona tone
  → Requires analysis of AI patterns before rewriting
  → Provides positive/negative examples
        ↓
[Gemini Flash Node — PASS 2: Humanize + Rewrite]
        ↓
[Function Node: PROMPT ENGINEERING LAYER — PASS 3]
  → Applies Template 3 (SEO Optimization Prompt)
  → Injects humanized article + target keyword
  → Requires reasoning about keyword placement
  → Requests schema markup, meta, tags, slug
        ↓
[Groq AI Node — PASS 3: SEO Optimization]
        ↓
[Function Node: Extract full SEO package from JSON]
        ↓
[IF Language = 'hi']
  → [Hugging Face Node — Translate to Hindi]
  → [Gemini Flash — Quality check Hindi output]
        ↓
[HTTP: Copyscape API — Plagiarism check]
        ↓
[IF Plagiarism > 20%]
  → Loop back to PASS 2 with "rewrite more originally" instruction
        ↓
[Supabase — Save complete article with status='ready']
        ↓
[Webhook — Trigger Workflow 3 (Images) simultaneously]
[Webhook — Trigger Workflow 4 (Publish) after image ready]
```

---

### WORKFLOW 3: Image Generation Agent

```
[Webhook Trigger — receives article title + topic + category]
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  → Applies Template 8 (Image Prompt Builder)
  → Injects article title, topic, category
  → Requires reasoning about visual concept
  → Specifies dimensions (1200x630) and no-text constraint
        ↓
[Groq AI Node — generate SD prompt JSON]
        ↓
[HTTP Node — POST to local AUTOMATIC1111 API]
  URL: http://localhost:7860/sdapi/v1/txt2img
  Body: {
    "prompt": "{positive_prompt}",
    "negative_prompt": "{negative_prompt}",
    "width": 1200,
    "height": 630,
    "steps": 25,
    "cfg_scale": 7,
    "sampler_name": "DPM++ 2M Karras"
  }
        ↓
[Function Node — Convert base64 to buffer]
        ↓
[Supabase Storage — Upload image, get public URL]
        ↓
[Supabase — Update article record with featured_image URL]
        ↓
[Webhook — Notify Workflow 4 that image is ready]
```

---

### WORKFLOW 4: Publishing Agent

```
[Webhook Trigger — article + image both ready]
        ↓
[Supabase — Fetch complete article record]
        ↓
[Function Node — Build publish payload]
  {
    title, slug, content, excerpt,
    featured_image, persona_id, source: 'ai',
    status: 'published', language,
    meta_title, meta_description, tags,
    schema_markup, keyword,
    published_at: new Date()
  }
        ↓
[HTTP POST — /api/publish on your blog]
  → Next.js API route saves to Supabase
  → Invalidates cache for homepage + category pages
  → Triggers static regeneration (ISR)
        ↓
[Google Search Console API — Request indexing for new URL]
        ↓
[Supabase — Update content_queue status to 'done']
        ↓
[Webhook — Trigger Workflow 5 (Repurposing)]
```

---

### WORKFLOW 5: Content Repurposing Agent

```
[Webhook Trigger — receives published article data]
        ↓
[Split into 3 parallel branches]

BRANCH A: SOCIAL MEDIA
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  → Applies Template 6 (Social Media Repurposing Prompt)
  → Platform-specific requirements injected
  → Examples of good/bad posts per platform included
  → Requires reasoning per platform before generating
        ↓
[Groq AI Node — Generate all 4 platform posts]
        ↓
[HTTP — Buffer API (free) — Schedule Twitter thread]
[HTTP — LinkedIn API — Schedule LinkedIn post]
[HTTP — Facebook Graph API — Schedule Facebook post]
[HTTP — Instagram Graph API — Schedule Instagram post]
  (Posts scheduled: Twitter immediately, others +2h, +4h, +6h)

BRANCH B: YOUTUBE SHORTS
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  → Applies Template 7 (YouTube Shorts Script Prompt)
  → Injects article + core insight
  → Requires time-coded script with on-screen text
        ↓
[Groq AI Node — Generate Shorts script]
        ↓
[edge-tts Node (free) — Text-to-speech voiceover]
  Command: edge-tts --voice en-US-GuyNeural --text "{script}" --write-media audio.mp3
        ↓
[Supabase Storage — Save script + audio file]
[Notification → Admin to record/upload video]

BRANCH C: EMAIL NEWSLETTER
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  → Prompt: Extract top 3 insights from article as newsletter snippet
  → Format: Title + 3 bullet insights + "Read more" link
  → Max 100 words per snippet
        ↓
[Gemini Flash — Generate newsletter snippet]
        ↓
[Supabase — Add to weekly_digest_queue table]
[Every Sunday 8AM Cron — compile all 7 days snippets]
        ↓
[Brevo API — Send weekly newsletter to all subscribers]
```

---

### WORKFLOW 6: SEO & Analytics Agent

```
[Cron: Every Sunday 9:00 AM]
        ↓
[Google Search Console API — fetch all article performance]
  → clicks, impressions, CTR, average position per URL
        ↓
[Ahrefs/SEMrush API — fetch keyword rankings]
        ↓
[Supabase — Store all data in seo_rankings table with timestamp]
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  Prompt: "You are an SEO analyst. Given this week's ranking data vs last week:
  <input>
    <ranking_data>{data}</ranking_data>
    <published_articles_this_week>{articles}</published_articles_this_week>
  </input>
  <reasoning_step>
    1. Which articles gained positions? Why?
    2. Which dropped? What might be the cause?
    3. Which keywords are in positions 5–15 (low-hanging fruit)?
    4. What content types performed best?
  </reasoning_step>
  Output: JSON with update_recommendations, new_topic_suggestions, 
  performance_summary, action_items"
        ↓
[Groq AI — Analyze + generate recommendations]
        ↓
[Supabase — Update dashboard data table]
        ↓
[For each article flagged for update]
  → Re-run through Article Writing Agent with 'update' flag
        ↓
[Gmail Node — Send weekly performance report to admin email]
```

---

### WORKFLOW 7: Comment Response Agent

```
[Webhook Trigger — fires when new comment posted on blog]
        ↓
[Supabase — Fetch comment + article details + persona]
        ↓
[Function Node: PROMPT ENGINEERING LAYER]
  → Applies Template 5 (Comment Reply Prompt)
  → Injects commenter name, comment, article title, persona
  → Requires sentiment analysis before reply
  → Provides example of good vs bad reply
        ↓
[Groq AI — Generate reply JSON]
        ↓
[IF action = 'flag']
  → Supabase: Update comment status to 'flagged'
  → Email admin for manual review
        ↓
[IF action = 'reply']
  → HTTP POST — /api/comments/reply
  → Post AI reply to comment thread
  → Supabase: Mark comment as 'approved'
```

---

### WORKFLOW 8: Community Article Review Notifier

```
[Supabase Webhook — fires when new article inserted with source='community']
        ↓
[Gmail Node — Email admin]
  Subject: "New article pending review: {title}"
  Body: Article title, author username, word count, preview link
        ↓
[Supabase — Ensure article status = 'pending']
        ↓
[Schedule: If not reviewed within 48 hours]
  → Send reminder email to admin
```

---

## 8. Phase 6 — Multiple AI Author Personas

### 8.1 Persona Profiles

| Persona | Slug | Specialty | Tone | Languages | Best For |
|---|---|---|---|---|---|
| **Aryan Mehta** | `aryan-mehta` | AI Tools & Productivity | Casual, enthusiastic | EN + HI | Tool reviews, listicles |
| **Priya Sharma** | `priya-sharma` | ML & Deep Learning | Academic but accessible | EN | Technical deep-dives |
| **Dev Kapoor** | `dev-kapoor` | AI for Business | Professional, data-driven | EN + HI | Business use cases |
| **Riya Singh** | `riya-singh` | AI Ethics & Future | Thoughtful, philosophical | EN | Opinion pieces |
| **Rohan Verma** | `rohan-verma` | Coding & Tutorials | Direct, technical | EN | How-tos, tutorials |

### 8.2 Persona Assignment Logic

```typescript
// In Workflow 2 — automatically assign persona by topic category
function assignPersona(category: string, language: string): string {
  const assignment: Record<string, string> = {
    'ai-tools': 'aryan-mehta',
    'machine-learning': 'priya-sharma',
    'ai-business': 'dev-kapoor',
    'ai-ethics': 'riya-singh',
    'tutorials': 'rohan-verma'
  }
  // Hindi articles prefer bilingual personas
  if (language === 'hi') {
    return ['aryan-mehta', 'dev-kapoor'][Math.floor(Math.random() * 2)]
  }
  return assignment[category] || 'aryan-mehta'
}
```

### 8.3 Persona Avatars

Generate 5 consistent AI avatars using Stable Diffusion:

```
Prompt template: "professional headshot portrait of a young Indian {gender} 
tech professional, {description}, warm confident smile, neutral background, 
high quality, photorealistic, linkedin profile photo style"
```

---

## 9. Phase 7 — SEO Strategy

### 9.1 Content Mix Strategy

| Article Type | Length | Target Keywords | Volume | Frequency |
|---|---|---|---|---|
| **Pillar (Long-form)** | 2000–3000w | Competitive head terms | High | 2/week |
| **Cluster (Medium)** | 1000–1500w | Informational mid-tail | Medium | 4/week |
| **Quick Win (Short)** | 500–800w | Long-tail, low competition | Low | 4/week |

### 9.2 Technical SEO — Auto-Configured

All of the following are auto-generated by the AI pipeline and injected at publish time:

- **Article Schema** (JSON-LD) — author, date, image, headline
- **FAQ Schema** — extracted from article H2s and content
- **Breadcrumb Schema** — category → article hierarchy
- **Open Graph tags** — for social sharing previews
- **Twitter Card meta** — for Twitter link previews
- **Sitemap** — auto-regenerated on every publish via Next.js
- **robots.txt** — configured to allow all crawlers
- **Canonical URLs** — prevents duplicate content issues (EN vs HI versions)
- **hreflang tags** — signals to Google which language version is for which audience
- **Internal linking** — AI suggests 3 internal links per article (Workflow 6)

### 9.3 Hindi SEO Advantage

Publishing in Hindi gives a massive competitive advantage:

- AI topics in Hindi have **10x less competition** than English equivalents
- Growing search volume: "ChatGPT kaise use karein" — 40K+ monthly searches, almost no quality results
- Target keywords: "AI kya hai", "machine learning in Hindi", "ChatGPT se paise kaise kamaye"
- Use Gemini Flash for Hindi (best free model for Indic languages)
- **Always** have the first 10 Hindi articles reviewed by a native speaker

### 9.4 Keyword Clustering Strategy

```
PILLAR PAGE: "Complete Guide to AI Tools for Developers"
  ├── "Best AI Code Completion Tools 2025" (cluster)
  ├── "GitHub Copilot vs Cursor vs Tabnine" (cluster)
  ├── "How to Set Up AI Pair Programming" (cluster)
  └── "Is AI Code Generation Safe for Production?" (cluster)
```

Build topic clusters systematically — 1 pillar page + 4–6 cluster articles per major topic.

---

## 10. Phase 8 — Live Keyword Dashboard

### 10.1 Dashboard Features

```
/admin/seo-dashboard
├── 📊 Overview Cards
│   ├── Total Published Articles
│   ├── Total Organic Clicks (this week)
│   ├── Average Position (all keywords)
│   └── Top Gaining Keyword
│
├── 📈 Performance Chart (Recharts)
│   └── Weekly clicks + impressions over 12 weeks
│
├── 🔑 Keyword Rankings Table
│   ├── Keyword | Article | Position | Change | Clicks | Impressions | CTR
│   └── Sortable, filterable, color-coded (green=gaining, red=dropping)
│
├── 📝 Content Queue Status
│   └── Today's 12 topics: Queued / Writing / Done / Failed
│
├── 💰 Revenue Estimator
│   └── Estimated AdSense revenue (pageviews × $3 RPM estimate)
│
└── 🌍 Language Split
    └── EN vs HI article performance comparison
```

### 10.2 Dashboard Tech Stack

```typescript
// Components used:
// - Recharts (line chart, bar chart)
// - Supabase realtime subscriptions (live updates)
// - Next.js Server Components (fast initial load)
// - TailwindCSS for styling

// Data refreshes:
// - Keyword rankings: weekly (from Workflow 6)
// - Content queue: realtime (Supabase subscription)
// - Revenue estimate: daily
```

---

## 11. Phase 9 — Content Repurposing Pipeline

```
PUBLISHED ARTICLE
        │
        ├──→ [Twitter/X Thread] — Posted immediately
        │
        ├──→ [LinkedIn Post] — Posted +2 hours
        │
        ├──→ [Instagram Post] — Posted +4 hours
        │
        ├──→ [Facebook Post] — Posted +6 hours
        │
        ├──→ [YouTube Shorts Script] — Saved for recording
        │         └──→ [TTS Audio (edge-tts)] — Auto-generated voiceover
        │
        └──→ [Email Snippet] — Added to weekly digest
                  └──→ [Every Sunday] — Compiled + sent via Brevo
```

### 11.1 Social Posting Schedule

| Platform | Timing | Format | Frequency |
|---|---|---|---|
| Twitter/X | Immediately | 5-tweet thread | Every article |
| LinkedIn | +2 hours | Professional post | Every article |
| Instagram | +4 hours | Caption + hashtags | Every article |
| Facebook | +6 hours | Casual post | Every article |
| YouTube Shorts | Manual upload | 60-sec script | Best 3/week |
| Email Newsletter | Every Sunday | Weekly digest | Weekly |

---

## 12. Phase 10 — Monetization Strategy

### 12.1 Google AdSense

- Apply after **30+ published articles** (minimum threshold)
- Ad placement positions (auto-injected in article template):
  - After first paragraph (highest CTR placement)
  - Mid-article (after 3rd H2)
  - End of article (before comments)
  - Sidebar (desktop only)
- Expected RPM: $3–$8 for AI/tech content

### 12.2 Google Ads (Paid Traffic)

- **Phase 1 (Days 1–60):** Build organic traffic first. No ad spend.
- **Phase 2 (Day 60+):** Start Google Search Ads
  - Target your own best-performing organic keywords
  - Budget: Start $5/day, scale based on RPM
  - Campaign type: Search → drive to top 5 articles
  - Conversion goal: Email list signup (build owned audience)

### 12.3 Affiliate Marketing

Affiliate links auto-injected by n8n based on article category (stored in Supabase lookup table):

| Article Category | Affiliate Product | Commission |
|---|---|---|
| AI Tools | Jasper AI | 30% recurring |
| AI Tools | Copy.ai | 45% recurring |
| Hosting/Setup | Hostinger | Up to $150/sale |
| Learning | Coursera AI courses | 45% per sale |
| Learning | Udemy | 10–15% per sale |
| Productivity | Notion AI | $16/referral |
| Developer Tools | GitHub Copilot | Referral bonus |
| General | Amazon (books) | 3–10% |

```typescript
// Affiliate injection logic in publishing API
function injectAffiliateLinks(content: string, category: string): string {
  const affiliateMap = await supabase
    .from('affiliate_links')
    .select('*')
    .eq('category', category)
  
  affiliateMap.data.forEach(affiliate => {
    // Replace natural mentions of the tool with tracked affiliate link
    const regex = new RegExp(`\\b${affiliate.tool_name}\\b`, 'g')
    content = content.replace(regex, 
      `<a href="${affiliate.url}" rel="nofollow sponsored" target="_blank">${affiliate.tool_name}</a>`
    )
  })
  return content
}
```

### 12.4 Own Products (Future Roadmap)

| Month | Product | Price | Revenue Potential |
|---|---|---|---|
| Month 3 | "Top 50 AI Prompts for Developers" PDF | $9 | $500+/month |
| Month 4 | "AI Tools Bible 2025" Ebook | $19 | $1000+/month |
| Month 6 | "Build AI Workflows with n8n" Mini-course | $79 | $2000+/month |
| Month 9 | Premium newsletter tier | $9/month | Recurring |

All products promoted through: email list, blog CTAs, and social media auto-posts.

---

## 13. Phase 11 — Email List Strategy

### 13.1 Setup

- **Tool:** Brevo (free — 300 emails/day, unlimited contacts)
- **Integration:** Supabase stores subscribers, n8n syncs to Brevo via API
- **Signup placement:** 
  - Popup after 30 seconds on page
  - End of every article
  - Sticky header bar
  - Homepage hero section

### 13.2 Lead Magnet (Auto-generated weekly by n8n)

```
Every Friday, n8n generates:
"Top 10 AI Tools & News This Week" — 1-page PDF
Generated by: Groq AI summarizing the week's published articles
Design: HTML → PDF via puppeteer (free)
Delivered via: Brevo automated email on signup
```

### 13.3 Welcome Email Sequence (5 emails, loaded into Brevo)

| Day | Email | Goal |
|---|---|---|
| Day 0 | "Here's your free AI tools guide!" | Deliver lead magnet |
| Day 1 | "The #1 AI mistake developers make" | Establish authority |
| Day 3 | "3 AI workflows saving me 10 hours/week" | Provide value |
| Day 5 | "Our most popular article this month" | Drive traffic |
| Day 7 | "What would help you most?" | Segmentation + engagement |

### 13.4 Weekly Newsletter (Auto-compiled by Workflow 5)

```
Every Sunday:
- Subject: "🤖 AI Weekly: [Top story headline]"
- 5–7 article snippets from the week
- One "Quick tip" generated by AI
- One affiliate recommendation (labeled as sponsored)
- Link to subscribe button for forwarding
```

**Goal:** 1,000 subscribers in 90 days → $200+/month from email alone

---

## 14. Week-by-Week Roadmap

| Week | Focus | Tasks | Milestone |
|---|---|---|---|
| **Week 1** | Foundation | Set up Next.js + Vercel + Supabase + Cloudflare. Get API keys (Groq, Gemini, Hugging Face). Set up n8n via Docker. Create DB schema. | Infrastructure live |
| **Week 2** | Auth + Editor | Build auth system (login/register/roles). Build article editor. Build admin panel. Set up Brevo for email. | Users can register + write |
| **Week 3** | AI Workflows 1+2 | Build Topic Research workflow. Build Article Writing workflow with Prompt Engineering Layer. Test end-to-end. | First 10 AI articles auto-published |
| **Week 4** | AI Workflows 3+4 | Build Image Generation workflow (Stable Diffusion). Build Publishing workflow. Full automation working. | 40+ articles live, fully automated |
| **Week 5** | Repurposing + Email | Build Workflow 5 (social + YouTube + email). Set up social accounts. Set up Brevo newsletter. | Social posting automated |
| **Week 6** | SEO + Dashboard | Build Workflow 6 (SEO analytics). Build live dashboard. Set up Google Search Console. Apply for AdSense. | SEO monitoring live |
| **Week 7** | Monetization | Add affiliate links system. Launch email list + lead magnet. Set up comment auto-reply (Workflow 7). | First revenue potential |
| **Week 8** | Hindi Content | Launch Hindi article pipeline. Set up hreflang. Test translation quality. | Hindi SEO advantage begins |
| **Month 3** | Optimize | Analyze top performers. Double down on best content types. Launch first digital product ($9 PDF). | $200–$500/month |
| **Month 6** | Scale | Launch mini-course. Run Google Ads on proven articles. Consider upgrading to VPS for n8n. | $500–$2000/month |

---

## 15. Free Tool Stack Summary

| Category | Tool | Cost | Purpose |
|---|---|---|---|
| Blog Framework | Next.js 14 | Free | Frontend + API |
| Hosting | Vercel | Free | Deploy + CDN |
| Database + Auth | Supabase | Free | DB + Auth + Storage |
| CDN + SSL | Cloudflare | Free | Speed + Security |
| Automation | n8n (self-hosted) | Free | All workflows |
| AI Writing | Groq (Llama 3.3 70B) | Free | Primary writing |
| AI Humanizing | Google Gemini 2.0 Flash | Free | Rewriting + SEO |
| Local AI | Ollama + Mistral 7B | Free | Fallback + fine-tune |
| Translation | Hugging Face Inference | Free | Hindi translation |
| Image Gen | Stable Diffusion (A1111) | Free | Featured images |
| TTS Audio | edge-tts | Free | YouTube Shorts voiceover |
| Text Editor | Tiptap | Free | Article editor |
| Email Marketing | Brevo | Free (300/day) | Newsletter + transactional |
| Social Scheduling | Buffer (free tier) | Free | Social media posts |
| Plagiarism | AI self-check + Copyscape | Free/limited | Content originality |
| Analytics | Google Analytics 4 | Free | Traffic analysis |
| SEO | Google Search Console | Free | Rank tracking |
| Charts | Recharts | Free | SEO dashboard |

**Total Monthly Cost: $0** ✅

---

## 16. Critical Warnings & Tips

### Hardware Limitations (Basic Laptop)
- **Never run simultaneously:** Stable Diffusion + Ollama + n8n + development server
- Schedule Stable Diffusion image generation overnight (10PM–6AM) via n8n cron
- Use **Groq** (cloud, free) for all article writing — never run Ollama for production writing
- Use Ollama only for testing prompts locally before deploying to Groq
- For 24/7 n8n uptime, migrate to **Oracle Cloud Free Tier** (permanent free VM) within Month 1

### AI Model Strategy
- **Groq free tier limits:** 14,400 requests/day — at 10 articles × 3 AI passes = 30 calls/day. Safely within limits.
- **Gemini free tier:** 1,500 requests/day — more than enough for humanizing + SEO
- **Hugging Face:** Rate limited — cache translations in Supabase to avoid repeat calls

### Google AdSense Policy
- Google allows AI-assisted content but requires genuine value for readers
- Your multi-pass humanization + real personas + mixed content types satisfies this
- Do NOT publish 10 articles on the same day when applying — spread them over 2–3 weeks
- Ensure Privacy Policy, About, Contact pages exist before applying

### Community Content Policy
- Add a clear Terms of Service for community contributors
- State that submitted content may be AI-enhanced before publishing
- NEVER auto-publish community content — always require admin approval
- Keep rejection emails kind and constructive (templates in Brevo)

### Hindi Content Quality
- Have the first 10 Hindi articles reviewed by a native speaker
- Common Gemini Hindi translation issues: literal translations that sound unnatural
- Add a "Hindi review" step in the workflow using a native speaker contact
- Use simpler vocabulary — many Hindi AI readers are beginners

### Prompt Engineering
- Always test new prompts with Ollama locally before deploying to Groq (save API credits)
- Update your prompt templates in `/lib/prompts/` as you discover what works
- Keep a "prompt changelog" — track which versions produced the best results
- The Reasoning step (`<reasoning_step>`) is the most important part — never skip it

---

## 17. Bonus Enhancement Ideas

1. **AI Competitor Gap Finder** — Weekly n8n workflow scrapes top 5 competitor blogs, identifies topics they've covered that you haven't, and adds them to your content queue automatically.

2. **Internal Linking AI Agent** — Monthly workflow scans all published articles, identifies missed internal linking opportunities, and auto-updates articles via the blog API.

3. **Podcast Auto-Generation** — Convert top 3 articles per week into podcast episodes using edge-tts → upload MP3 to Anchor.fm (free) → distribute to Spotify and Apple Podcasts automatically.

4. **Backlink Outreach Automation** — n8n agent finds blogs in your niche, extracts contact emails via Hunter.io (free tier), generates personalized outreach emails via AI, and sends via Brevo.

5. **AI Content Calendar** — Dashboard view showing the next 30 days of planned content. AI assigns personas, estimates publication dates, and flags any content gaps in topic coverage.

6. **Real-Time AI Chat Widget** — Embed a small chat widget on articles powered by Groq API. Readers can ask questions about the article → drives engagement + session time → better SEO signals.

7. **Trending Topic Alerts** — n8n monitors for sudden spikes in AI topics (e.g., a major model launch). If a topic surges, it immediately queues an emergency article outside the normal schedule.

8. **A/B Testing Headlines** — Publish each article with 2 different titles. Google Search Console data after 2 weeks tells you which title gets more clicks → auto-update to the winner.

9. **User-Generated Content (UGC) Incentive** — Award "Author" status to community members who get 3+ articles published. Give them a public profile page → incentivizes quality contributions.

10. **WhatsApp Newsletter** — Use WhatsApp Business API (free tier) to send weekly article digests to subscribers who prefer WhatsApp over email. Especially powerful for Hindi audience in India.

11. **AI Image Alt-Text Generator** — For every generated image, automatically create descriptive alt text using Gemini Vision API (free) → improves image SEO and accessibility.

12. **Content Freshness Bot** — Quarterly workflow identifies articles older than 6 months with dropping rankings → automatically rewrites and updates them with current information.

13. **Schema Testing Automation** — After each article publishes, n8n pings Google's Rich Results Test API to verify schema markup is valid → alert admin if schema errors detected.

14. **Revenue Dashboard** — Combine AdSense API + affiliate click data + subscriber count into a single "revenue overview" dashboard panel → see exactly how much each article earns.

15. **Multi-Blog Expansion** — Once profitable, clone the entire system for a second niche blog (e.g., "AI for Finance" or "AI for Healthcare"). Same n8n workflows, new Supabase project, new personas.

---

*Blueprint created: February 2026 | Version 1.0*
*Built for: Passive Income AI Blog — English + Hindi | Budget: $0*

---
description: Comprehensive plan for Phase 1 - Foundation & Project Setup for AI agents
---

# Phase 1: Foundation & Project Setup
**System Objective:** Initialize the foundational architecture of the AI-powered Next.js + Supabase blogging platform without errors, ensuring strict adherence to Modern React patterns (App Router, Server Components).

## 🧠 System Role & Guidelines
**Role:** You are an elite Next.js 14 and Supabase Full-Stack Architect.
**Constraints Guidelines:**
- **No deprecated approaches:** Exclusively use App Router (`app/`) instead of Pages Router (`pages/`).
- **TypeScript First:** Ensure strict type safety across all configurations.
- **Component Design:** Prioritize Server Components over Client Components unless state or interactivity (`useState`, `onClick`, `useEffect`) is strictly necessary.
- **Supabase Integration:** Follow the `@supabase/ssr` documentation patterns. Never use the deprecated `@supabase/auth-helpers-nextjs`.

---

## 🛠️ Step-by-Step Execution Plan

### Step 1: Initialize Core Infrastructure
**Context:** Need a clean Next.js 14 project with specific tooling.
**Instructions:**
1. Verify if the project `ai-blog` already exists. (Skip creation if `app/` and `package.json` exist).
2. Clean up boilerplate: Delete everything in `app/page.tsx` and replace with a simple `main` semantic tag. E.g.: `export default function Home() { return <main>AI Blog Initialized</main>; }`
3. Erase Next.js boilerplate CSS within `app/globals.css`, but preserve the Tailwind directives and the CSS variables established by shadcn/ui.
4. Verify the installation of utility libraries: `clsx`, `tailwind-merge`, `lucide-react`, `date-fns`.

### Step 2: Supabase Connectivity Setup
**Context:** Set up connection protocols for the database and authentication layers.
**Instructions:**
1. Ensure `@supabase/supabase-js` and `@supabase/ssr` are installed.
2. In `lib/supabase.ts`, implement three separate Supabase client builders:
   - `createBrowserClient` (for Client Components)
   - `createServerClient` (for Server Components/Pages)
   - `createServerActionClient` (Specifically optimized for Server Actions)
3. Ensure `.env.local` contains placeholders for `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`.

### Step 3: Database Schema & RLS Execution (SQL)
**Context:** Generate the source of truth for the database architecture.
**Instructions:**
1. Create `supabase/migrations/0000_initial_schema.sql`.
2. Insert the complete schema definition from the Blueprint `AI_Blogging_Blueprint.md` (Table definitions for `profiles`, `personas`, `articles`, `content_queue`, `comments`, `seo_rankings`, etc.).
3. **Security Audit Check:**
   - Verify `auth.users` references are properly mapped.
   - Verify Row Level Security (RLS) policies exist and are enabled for: `profiles`, `articles`, and `comments`.
   - Verify Admin RLS bypass logic is securely mapping to `role = 'admin'`.

### Step 4: Folder and Routing Architecture
**Context:** Set up the Next.js Route Groups (`()`) to logically separate the monolithic app.
**Instructions:**
1. Generate the exact folder structure:
   ```text
   app/
   ├── (public)/
   │   ├── page.tsx
   │   └── blog/[slug]/page.tsx
   ├── (auth)/
   │   ├── login/page.tsx
   │   ├── register/page.tsx
   │   └── verify/page.tsx
   ├── (dashboard)/
   │   ├── dashboard/page.tsx
   │   ├── write/page.tsx
   │   └── my-articles/page.tsx
   ├── (admin)/
   │   ├── admin/page.tsx
   │   ├── admin/articles/page.tsx
   │   └── admin/queue/page.tsx
   ```
2. For each dynamically generated `page.tsx`, populate it with a minimal React functional component exporting default, returning semantic UI. E.g., `export default function AdminDashboard() { return <div>Admin Dashboard</div>; }`.
3. Create auxiliary structure directories: `components/`, `lib/`, `types/`, and `actions/`.

---

## ✅ Verification Protocol
Before marking Phase 1 as complete, the AI must verify:
- [ ] `npm run lint` yields 0 errors.
- [ ] `npm run build` compiles successfully without type mismatches.
- [ ] The SQL migration file accurately represents the exact schema without syntax errors.
- [ ] The Route Groups accurately segregate the UI layers.

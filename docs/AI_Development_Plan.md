# AI-Powered Blogging System - Development Plan

This document serves as a step-by-step master plan for AI models to incrementally build the AI Blogging Platform described in `AI_Blogging_Blueprint.md`. Each phase contains specific, actionable tasks designed for an AI to execute.

## Prerequisites
- Target Directory: `c:\Users\sagar\Documents\Personal\Projects\AiArticle`
- Tech Stack: Next.js 14, TypeScript, Tailwind CSS, Supabase, TipTap, shadcn/ui (recommended for components).

---

## Phase 1: Foundation & Project Setup
**Goal:** Initialize the Next.js project, database schema, and core configurations.

### Task 1.1: Next.js Initialization
- Run `npx create-next-app@latest ai-blog --typescript --tailwind --eslint --app --src-dir false --import-alias "@/*"` inside the target directory.
- Clear the default boilerplate in `app/page.tsx` and `app/globals.css`.
- Install necessary UI/utility libraries: `npm install clsx tailwind-merge lucide-react date-fns`.

### Task 1.2: Supabase Setup
- Install Supabase clients: `npm install @supabase/supabase-js @supabase/ssr`.
- Create `.env.local` and add placeholders for `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`.
- Create `lib/supabase.ts` to export client, server component, and server action Supabase clients (using `@supabase/ssr`).

### Task 1.3: Database Schema (SQL)
- Create a `supabase/migrations/0000_initial_schema.sql` file containing all the SQL from section 3.3 of `AI_Blogging_Blueprint.md`.
- Ensure Row Level Security (RLS) policies are correctly defined for `profiles`, `articles`, and `comments` tables.

### Task 1.4: Project Structure Organization
- Create the core routing directory structure:
  - `app/(public)/page.tsx`, `app/(public)/blog/[slug]/page.tsx`
  - `app/(auth)/login/page.tsx`, `app/(auth)/register/page.tsx`, `app/(auth)/verify/page.tsx`
  - `app/(dashboard)/dashboard/page.tsx`, `app/(dashboard)/write/page.tsx`, `app/(dashboard)/my-articles/page.tsx`
  - `app/(admin)/admin/page.tsx`, `app/(admin)/admin/articles/page.tsx`, `app/(admin)/admin/queue/page.tsx`
- Create `components/`, `lib/`, and `types/` directories.

---

## Phase 2: Authentication System
**Goal:** Implement user registration, login, and robust route protection based on roles.

### Task 2.1: Auth Helper Functions
- Implement server-side auth actions in `lib/auth.ts`: `signIn`, `signUp`, `signOut`, `getSession`, and `getUserRole`.
- Integrate Supabase Auth to ensure a `profile` record is created (triggering from Supabase or handling it via the API/action) when a new user registers.

### Task 2.2: Middleware & Route Protection
- Create `middleware.ts` in the root directory.
- Implement logic to check sessions using `@supabase/ssr` or `@supabase/auth-helpers-nextjs`.
- Protect `/dashboard/*` (requires active session).
- Protect `/admin/*` (requires active session AND `role === 'admin'`).
- Redirect unauthenticated users to `/login`.

### Task 2.3: Authentication UI
- Build `components/AuthForms/LoginForm.tsx` and `components/AuthForms/RegisterForm.tsx`.
- Connect these forms to the server actions created in Task 2.1.
- Add error handling and loading states.
- Create the verification landing page (`/verify`).

---

## Phase 3: The Manual Writing Engine (TipTap)
**Goal:** Build the rich-text editing experience for manual and community article submissions.

### Task 3.1: TipTap Editor Component
- Install TipTap: `npm install @tiptap/react @tiptap/starter-kit @tiptap/extension-image @tiptap/extension-link @tiptap/extension-character-count @tiptap/extension-placeholder`
- Create `components/Editor/ArticleEditor.tsx`.
- Implement a toolbar with Bold, Italic, H2, List, Code, and "AI Enhance" placeholder functionality.
- Add fields for Title, Category, Language (en/hi), and Tags.

### Task 3.2: Submission Logic
- Implement the "Submit" function inside `ArticleEditor.tsx`.
- For standard users (author/user): Insert into `articles` table with `status: 'pending'`, `source: 'community'`.
- For admins: Insert with `status: 'published'`, `source: 'manual'`, and `published_at: NOW()`.
- Add redirect logic upon successful submission.

### Task 3.3: Dashboard & Articles List
- Build `app/(dashboard)/my-articles/page.tsx`.
- Fetch and display the logged-in user's articles with status badges (Draft/Pending/Published).
- Build the main `app/(dashboard)/dashboard/page.tsx` with basic welcome and stats placeholders.

---

## Phase 4: Admin Panel & API Webhooks
**Goal:** Create the moderation queue for community posts and the receiving webhooks for n8n AI workflows.

### Task 4.1: The Moderation Queue
- Build `app/(admin)/admin/queue/page.tsx`.
- Fetch all articles from Supabase where `status='pending'`.
- Create UI for admins to Review, Edit, Approve (change to `published`), or Reject articles.

### Task 4.2: Publishing API Endpoint (for n8n)
- Create `app/api/publish/route.ts`.
- Secure this endpoint (e.g., require an API secret header matching an env variable).
- Parse the incoming JSON payload (matching the AI structure: title, slug, content, meta, etc.).
- Insert/Update the `articles` table with `status='published'`, `source='ai'`, and current timestamp.
- Trigger Next.js cache revalidation for the homepage and the specific article path.

### Task 4.3: AI Tool API Stubs (Optional/Mock initially)
- Create `app/api/enhance-article/route.ts` and `app/api/generate-seo/route.ts`.
- These will later connect to Groq/Gemini APIs, but initially can return mocked JSON data to ensure the editor UI works.

---

## Phase 5: Public Blog Frontend
**Goal:** Build out the public-facing pages to display published content beautifully and fast.

### Task 5.1: Global Layout & Navigation
- Build a responsive Navigation bar (`components/Navbar.tsx`) with dynamic links based on session state (Login vs. Dashboard).
- Build a generic Footer.
- Apply a clean, modern Tailwind configuration (typography plugin is highly recommended: `npm i -D @tailwindcss/typography`).

### Task 5.2: Homepage & Article Cards
- Create a reusable `components/ArticleCard.tsx` displaying the featured image, title, excerpt, persona/author, date, and category.
- In `app/(public)/page.tsx`, fetch the latest `published` articles from Supabase and render them in a responsive grid.

### Task 5.3: Dynamic Article Page
- Build `app/(public)/blog/[slug]/page.tsx`.
- Fetch the article by slug. Return generic 404 if not found or not `published`.
- Render the HTML content safely. Add the `prose prose-lg dark:prose-invert` classes to the content container.
- Display tags, author/persona bio underneath the content.

### Task 5.4: Commenting System
- Create `components/CommentSection.tsx`.
- Fetch comments for the current article.
- Add a text area for users to submit new comments (insert into `comments` table with `status='pending'`).

---

## Phase 6: SEO & Optimization
**Goal:** Ensure technical SEO is perfect and handles Hindi/English distinctions dynamically.

### Task 6.1: Dynamic Metadata Implementation
- Implement `generateMetadata` in `app/(public)/blog/[slug]/page.tsx`.
- Dynamically extract the title, description, and Open Graph image from the Supabase payload.

### Task 6.2: Schema Markup Injection
- Extract the `schema_markup` field from the article payload.
- Inject a `<script type="application/ld+json">` tag safely into the article page's `<head>`.

### Task 6.3: Sitemap Generation
- Create `app/sitemap.ts`.
- Query all active `slugs` and `updated_at` dates from Supabase.
- Return a valid XML sitemap array for Next.js to render.

### Task 6.4: Language/Hreflang Tags (Optional/Advanced)
- Add logic in the generic layouts to output `<link rel="alternate" hreflang="hi" ...>` if language settings are detected, catering to the dual language Strategy.

---

## Phase 7: n8n Integration & Handover
**Goal:** Final checks to ensure the Next.js app is ready to receive data from the self-hosted n8n workflows outlined in Phase 5 of the Blueprint.

### Task 7.1: Verify Supabase Triggers
- Ensure changes in the `articles` table trigger appropriate responses (e.g., Supabase Webhooks to notify n8n).

### Task 7.2: Final Deployment Build
- Run standard format, lint, and build checks locally.
- Confirm Vercel deployment settings.

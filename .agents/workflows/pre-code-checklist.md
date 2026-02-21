---
description: Mandatory checklist before writing any code in the ai-blog project
---

# Pre-Code Checklist

**CRITICAL**: Complete this entire checklist BEFORE writing a single line of code.

---

## 1. Requirement Understanding

- [ ] **Read the full requirement** - Don't skim, read carefully.
- [ ] **Identify the goal** - What specific problem are we solving?
- [ ] **Define success criteria** - How will we know the implementation is successful?
- [ ] **Check scope** - Which part of the system does this affect?
  - 🌐 Public Blog (SEO, reading experience)
  - 🔐 Authentication (Login, Register)
  - 👤 User Dashboard (Drafting, community submissions)
  - ⚙️ Admin Panel (Moderation queue, SEO analytics)
  - 🤖 AI Webhooks (n8n API endpoints)

---

## 2. Context Reconstruction

- [ ] **Read the Blueprints** - Review `AI_Blogging_Blueprint.md` and `docs/AI_Development_Plan.md` for architectural context.
- [ ] **Review appropriate phase docs** - Read `docs/phase1.md` if working on foundation tasks.
- [ ] **Check recent commits** - `git log --oneline -10` to see what was just implemented.
- [ ] **Verify environment** - `.env.local` exists and contains Supabase keys.

---

## 3. Pattern Research

- [ ] **Review Supabase Clients** - Study `lib/supabase.ts` to understand how to instantiate clients (Browser, Server Component, Server Action).
- [ ] **Review existing UI Components** - Check `components/ui/` for existing `shadcn/ui` components before building custom ones.
- [ ] **Study Route Groups** - Understand the separation between `(public)`, `(auth)`, `(dashboard)`, and `(admin)`.
- [ ] **Check for similar work** - Has a similar Server Action or Server Component been built already?

---

## 4. Architecture Validation

- [ ] **Verify Component Strategy** - 
  - *Data Fetching?* → Use Server Components (no `'use client'`).
  - *Interactivity/State?* → Use Client Components (`'use client'`).
- [ ] **Plan Mutations** - 
  - *UI interaction?* → Use Server Actions (`'use server'`).
  - *n8n or external trigger?* → Use Route Handlers (`app/api/.../route.ts`).
- [ ] **Plan Data Flow** - Pass fetched data from Server Components down to Client Components as props.
- [ ] **Plan Cache Invalidation** - Where will `revalidatePath()` be needed after a mutation?

---

## 5. Database & Schema Review

- [ ] **Check Supabase Migrations** - Review `supabase/migrations/` for the current source of truth.
- [ ] **Verify models exist** - Are all needed tables (`articles`, `profiles`, `personas`, etc.) present?
- [ ] **Schema changes needed?** - If YES:
  - Plan the new SQL migration file carefully.
  - Remember to generate/update `types/supabase.ts`.

---

## 6. Security & Permission Planning

- [ ] **Identify required access level** - 
  - Public?
  - Authenticated User?
  - Admin only?
- [ ] **Plan Middleware Integration** - Does `middleware.ts` need updating to protect new routes?
- [ ] **Plan RLS (Row Level Security)** - 
  - Do we need new Supabase RLS policies?
  - E.g., `Users can update their own articles`, `Admins have full access`.
- [ ] **Plan Server Action checks** - Ensure `await supabase.auth.getSession()` is validated before any database mutation.

---

## 7. Clarifying Questions

**Ask the user if ANY of these are unclear:**

- [ ] **UI/UX Design** - Does this need a specific `shadcn/ui` component or custom styling?
- [ ] **Database Schema** - Are there missing columns in the tables to support this feature?
- [ ] **Authorization** - Exactly who should be able to view/edit this data?
- [ ] **AI Integration** - Does this interface directly with Prompt Engineering or n8n webhooks?

**DO NOT ASSUME**. If unclear, ask before proceeding.

---

## 8. Dependencies Check

- [ ] **Review package.json** - Are all needed dependencies installed?
- [ ] **Check for `shadcn/ui` components** - Run `npx shadcn@latest add <component>` if a new core UI piece is needed.
- [ ] **Consider alternatives** - Try to use native Next.js features or already installed packages (like `lucide-react`, `date-fns`) before adding massive new dependencies.

---

## 9. Implementation Plan

- [ ] **Define order of execution**:
  1. Database Schema updates / RLS definitions (if required)
  2. Server Actions (Backend logic & Supabase mutations)
  3. UI Components (Client components, hooks, styling)
  4. Application Pages (Server components, data fetching, wiring it all together)
- [ ] **List files to modify** - What existing files will change?
- [ ] **Estimate complexity** - Is this simple (just UI), medium (UI + Server Action), or complex (DB + API + AI Webhook)?

---

## Final Verification

Before proceeding to implementation:

- [ ] **All checklist items complete** ✅
- [ ] **No unanswered questions** ✅
- [ ] **Server vs. Client architecture validated** ✅
- [ ] **Security (RLS/Auth) validated** ✅
- [ ] **Ready to code** ✅

---

## If Any Item is ❌

**STOP**. Do not proceed with implementation.

1. **Ask clarifying questions** to the user.
2. **Research the blueprints** for answers.
3. **Review Next.js/Supabase documentation** for guidance.

---

## Checklist Complete ✅

You may now proceed to implementation following:
- `.agents/workflows/feature-implementation.md`
- The foundational rules in `docs/phase1.md`

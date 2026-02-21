---
description: Required steps and verification gates after completing an implementation phase.
---

# Post-Implementation Checklist Workflow

**MANDATORY**: Complete these steps after writing code for any feature or phase, before considering the work "done". This workflow is specifically tailored for the Next.js 14 App Router and Supabase `ai-blog` architecture.

---

## 1. Code Compilation & Build

- [ ] **Type Check** - Run `npx tsc --noEmit` to verify strict TypeScript adherence.
- [ ] **Build the project** - Run `npm run build` to generate the `.next/` directory.
- [ ] **Verify Server vs Client Boundaries** - Ensure no errors indicating `useState` or browser-only APIs leaked into Server Components.
- [ ] **Check for warnings** - Address any build-time warnings raised by Next.js.

---

## 2. Code Quality & Consistency

### Linting & Formatting
- [ ] **Run ESLint** - `npm run lint`
- [ ] **Fix auto-fixable issues** - Allow the linter to fix standard formatting issues.
- [ ] **Resolve remaining errors** - Manually fix any `lint` warnings (e.g., unused variables, missing Alt text on `next/image`).

### Code Review (Self-Audit)
- [ ] **Self-review changes** - `git diff` to review all changes.
- [ ] **Check for `console.log`** - Remove debugging statements before committing.
- [ ] **Check for TODOs** - Resolve immediately or document them properly in issue trackers.
- [ ] **Verify Database Types** - If Supabase tables were modified, ensure `types/supabase.ts` accurately reflects the new schema.

---

## 3. Database & Authentication Verification

### Supabase Architecture Checks
- [ ] **RLS Policies Enabled** - Ensure New/Updated tables have Row Level Security enabled.
- [ ] **Client Implementation check** - Confirm `@supabase/ssr` is used appropriately:
  - `createServerClient` for fetching in Server Components.
  - `createServerActionClient` for mutations in Server Actions.
  - `createBrowserClient` for Client Component interactivity.
- [ ] **Session Verification** - Verify Server Actions and API Routes check `const { data: { session } } = await supabase.auth.getSession()` before executing mutations.

---

## 4. Manual UI & Interaction Verification

### Start Development Server
- [ ] **Start server** - `npm run dev`
- [ ] **Check for startup errors** - Ensure clean startup.

### Test Core User Journeys
**Use the browser to manually test the feature:**

#### Authentication State
- [ ] **Logged Out State** - Attempt to access protected dashboard/admin routes. Ensure middleware redirects to `/login`.
- [ ] **Logged In State** - Access standard dashboard routes successfully.
- [ ] **Admin State** - If testing admin features, ensure user has `role = 'admin'` in the `profiles` table.

#### CRUD Operations (Create, Read, Update, Delete)
- [ ] **Test Form Submissions** - Fill out UI forms (`shadcn/ui`) and submit.
- [ ] **Verify Toast/Sonner Notifications** - Ensure success/error UI feedback appears.
- [ ] **Verify Cache Invalidation** - Confirm the UI updates immediately after a mutation (ensuring `revalidatePath` was called in the Server Action).
- [ ] **Verify Supabase Data** - Check the Supabase Dashboard/Table Editor to ensure data was written exactly as expected.

---

## 5. Security & Performance Review

- [ ] **Route Protection** - `middleware.ts` accounts for new protected paths.
- [ ] **Input Validation** - Forms and Server Actions validate input (e.g., checking if Title is empty).
- [ ] **No Secrets Exposed** - `NEXT_PUBLIC_SUPABASE_ANON_KEY` is public, but verify `SUPABASE_SERVICE_ROLE_KEY` is NEVER exposed to the client or checked into Git.
- [ ] **Data Fetching optimization** - Ensure Server Components are used for data fetching to prevent loading spinners and client-side waterfalls.

---

## 6. Git Commit

### Stage Changes
- [ ] **Check status** - `git status`
- [ ] **Verify staged changes** - `git diff --staged`

### Commit Standard
- [ ] **Write commit message** - Follow conventional commits:
  - `feat: add <feature> module`
  - `fix: resolve hydration error in <component>`
  - `refactor: extract <logic> to hooks`
  - `docs: update <documentation>`
- [ ] **Commit** - `git commit -m "..."`

---

## 7. Handoff

- [ ] **Push to Branch** - `git push origin <branch-name>`.
- [ ] **Create Pull Request** (if applicable) - Link to the phase/feature from `AI_Development_Plan.md`.

---

## ✅ Quality Gates Summary

All of these MUST be checked before considering work complete:

- ✅ `npm run build` succeeds perfectly.
- ✅ No ESLint errors.
- ✅ Supabase RLS is active on mutated tables.
- ✅ Data fetches happen on the server, mutations invalidate paths properly.
- ✅ Manual browser testing confirms the happy path works.

**If any gate fails, the feature phase is NOT complete.**

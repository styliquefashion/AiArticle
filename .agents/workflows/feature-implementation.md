---
description: Complete workflow for implementing new features in a Next.js App Router + Supabase project following established patterns.
---

# Feature Implementation Workflow

This workflow guides you through implementing a new feature in the Next.js `ai-blog` application.

## Prerequisites

- [ ] Read `AI_Blogging_Blueprint.md` and `AI_Development_Plan.md`.
- [ ] Understand the feature requirements and scope.
- [ ] Ensure `.env.local` contains active `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`.

---

## Phase 1: Analysis & Implementation Planning

### 1. Complete Pre-Implementation Checklist

- [ ] Understand the requirement and expected outcome.
- [ ] Identify affected UI route groups (`(public)`, `(admin)`, `(dashboard)`, etc.).
- [ ] Validate database schema sufficiency (does the `supabase/migrations/` need an update?).
- [ ] Decide on the data-fetching strategy (Server Component vs Client Component).
- [ ] Check if the action requires specific RLS (Row Level Security) user roles.

### 2. Review established patterns

- [ ] Study Next.js Server Actions (`actions.ts`).
- [ ] Study how Supabase clients are instantiated (`@supabase/ssr`).
- [ ] Study reusable UI components built with `shadcn/ui` in `components/ui/`.
- [ ] Review how forms are submitted using React `useFormStatus` or React Hook Form `useForm`.

### 3. Plan the Implementation

Document (mentally or in comments):
- Which new Database Tables or Types are needed?
- What Server Actions will process mutations (Create, Update, Delete)?
- Which components will handle the View logic?
- Where should caching and revalidation (`revalidatePath`) occur?
- Are there specific authentication/role checks required?

---

## Phase 2: Implementation

### Step 1: Database Updates (If necessary)
If modifying database tables:
1. Make raw SQL changes locally or via Supabase dashboard.
2. Ensure you have the corresponding TypeScript types updated.
   - Run Supabase type generation (e.g., `npx supabase gen types --lang=typescript --local > types/supabase.ts`) if CLI is configured.

### Step 2: Implement Server Actions
Create or update an actions file (e.g., `app/actions/<feature>.ts` or adjacent to the component):
- Instantiate Supabase Server Action client.
- Add authentication token/session verification.
- Query/mutate data safely.
- Use `revalidatePath` or `revalidateTag` to update cache.

```typescript
'use server'

import { createServerActionClient } from '@/lib/supabase'
import { revalidatePath } from 'next/cache'

export async function createFeature(formData: FormData) {
  const supabase = createServerActionClient()
  const { data: { session } } = await supabase.auth.getSession()

  if (!session) throw new Error('Unauthorized')

  const title = formData.get('title')
  
  const { error } = await supabase.from('feature_table').insert({
    title,
    user_id: session.user.id
  })

  if (error) throw new Error(error.message)
  
  revalidatePath('/dashboard/features')
  return { success: true }
}
```

### Step 3: UI Components
Create your feature component (`components/<feature>/<FeatureForm>.tsx`):
- Use `shadcn/ui` components (Input, Button, Card, Label).
- If interactivity/form is needed, make it a `'use client'` component.
- Display `toast` or `sonner` notifications upon Server Action success/failure.

### Step 4: Page Route Integration
Create or update `app/(group)/<route>/page.tsx`:
- Render as a default **Server Component**.
- Fetch initial state asynchronously using a Supabase Server Component client.
- Pass the fetched standard data directly down to the Client Component as props.

```typescript
import { createServerClient } from '@/lib/supabase'
import FeatureForm from '@/components/feature/FeatureForm'

export default async function FeaturePage() {
  const supabase = createServerClient()
  const { data: features } = await supabase.from('feature_table').select('*')

  return (
    <main>
      <h1>Features</h1>
      <FeatureForm initialData={features} />
    </main>
  )
}
```

---

## Phase 3: Testing & Verification

### Step 1: Compilation Verifications
```bash
npm run build
```
- Ensure zero TypeScript compiler errors.
- Ensure all Route Groups build properly as Server/Static pages.

### Step 2: Linter Verifications
```bash
npm run lint
```
- Fix ES Lint/Prettier warnings.

### Step 3: Manual Browser Testing
- Start Development Server: `npm run dev`
- Verify the specific feature route renders without hydration mismatch errors.
- Verify User Authentication boundaries blocks/allows access appropriately.
- Submit Data via your form and verify the UI updates optimistically or via `revalidatePath`.
- Verify the Supabase database correctly reflects the submitted entry.

---

## Phase 4: Code Quality & Commit

### Step 1: Add JSDoc / Type Comments
Add concise documentation to complex Server Actions or deeply nested components.

### Step 2: Review Output
```bash
git status
git diff
```
Ensure you have only touched the files associated with this specific feature.

### Step 3: Stage and Commit
```bash
git add .
git commit -m "feat: implement <feature> module

- Add/Update <feature> DB schema / API integration
- Create Server Actions targeting `table_name`
- Build UI components using shadcn/ui
- Add `revalidatePath` logic for UI caching"
```

---

## Common Issues & Solutions

### Issue: "React Server Components cannot use hooks"
- **Solution:** You accidentally imported a hook (like `useState` or `useFormState`) into a Server Component. Add `'use client'` to the top of the file, or split the logic into a separate smaller Client Component and import it.

### Issue: "Supabase authentication session is null on Server Actions"
- **Solution:** Verify you are using the correct Cookie handling logic (`@supabase/ssr` with `cookies()`).

### Issue: "Navigation/UI does not update after form submission"
- **Solution:** Ensure you call `revalidatePath('/your/route')` inside your Server Action after the Supabase mutation is successful.

### Issue: "Type error: Property does not exist on type 'Database'"
- **Solution:** The database SQL schema was updated, but TypeScript types were not regenerated. Update your local `types/supabase.ts` definitions.

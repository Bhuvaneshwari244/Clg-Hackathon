# Copy-Paste Setup Guide for Supabase

Follow these steps exactly. Just copy and paste!

---

## STEP 1: Set Up Database Tables

### 1.1 Open SQL Editor
- Go to: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/sql/new

### 1.2 Copy This SQL Code

Open the file: `supabase/migrations/20260329_initial_schema.sql`

Or copy from here:

```sql
-- Copy the ENTIRE content from supabase/migrations/20260329_initial_schema.sql
-- It starts with: -- Initial database schema for AgriLink
-- It ends with: GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO anon, authenticated;
```

### 1.3 Paste and Run
- Paste the SQL code into the editor
- Click "RUN" button (bottom right)
- Wait for "Success. No rows returned"

✅ Database tables created!

---

## STEP 2: Deploy Edge Function #1 - Satellite NDVI

### 2.1 Open Edge Functions
- Go to: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/functions

### 2.2 Create New Function
- Click "Create a new function"
- Function name: `get-satellite-ndvi`

### 2.3 Copy Function Code

Open the file: `supabase/functions/get-satellite-ndvi/index.ts`

The code starts with:
```typescript
import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
```

And ends with:
```typescript
});
```

### 2.4 Paste and Deploy
- Paste the entire code
- Click "Deploy function"
- Wait for deployment to complete

✅ Function 1 deployed!

---

## STEP 3: Deploy Edge Function #2 - Crop Diagnosis

### 3.1 Create New Function
- Click "Create a new function"
- Function name: `diagnose-crop`

### 3.2 Copy Function Code

Open the file: `supabase/functions/diagnose-crop/index.ts`

### 3.3 Paste and Deploy
- Paste the entire code
- Click "Deploy function"

✅ Function 2 deployed!

---

## STEP 4: Deploy Edge Function #3 - Mandi Rates

### 4.1 Create New Function
- Click "Create a new function"
- Function name: `fetch-mandi-rates`

### 4.2 Copy Function Code

Open the file: `supabase/functions/fetch-mandi-rates/index.ts`

### 4.3 Paste and Deploy
- Paste the entire code
- Click "Deploy function"

✅ Function 3 deployed!

---

## STEP 5: Verify Everything

### 5.1 Check Database Tables
- Go to: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/editor
- You should see these tables:
  - ✅ profiles
  - ✅ crop_health_logs
  - ✅ diagnosis_logs

### 5.2 Check Edge Functions
- Go to: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/functions
- You should see:
  - ✅ get-satellite-ndvi (Active)
  - ✅ diagnose-crop (Active)
  - ✅ fetch-mandi-rates (Active)

---

## STEP 6: Test Your App

### 6.1 Restart Dev Server
```bash
npm run dev
```

### 6.2 Test Features
1. Open: http://localhost:8080/crop-health
2. Click "Analyze Crop Health"
3. Should work with your Supabase backend!

---

## Troubleshooting

### If you see "Function not found" error:
- Make sure function names are EXACTLY:
  - `get-satellite-ndvi` (with hyphens, not underscores)
  - `diagnose-crop`
  - `fetch-mandi-rates`

### If database queries fail:
- Go back to SQL Editor
- Run the migration SQL again
- Check for any error messages

### If nothing works:
- Clear browser cache
- Restart dev server
- Check browser console (F12) for errors

---

## Quick Links

- SQL Editor: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/sql/new
- Edge Functions: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/functions
- Database Tables: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/editor
- Logs: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn/logs/edge-functions

---

## Summary

✅ Step 1: Run SQL migration (creates tables)
✅ Step 2: Deploy get-satellite-ndvi function
✅ Step 3: Deploy diagnose-crop function
✅ Step 4: Deploy fetch-mandi-rates function
✅ Step 5: Verify everything
✅ Step 6: Test your app

Total time: ~5 minutes

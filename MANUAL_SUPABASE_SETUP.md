# Manual Supabase Setup (No CLI Required)

Since Supabase CLI installation is having issues, follow these steps to set up everything manually through the Supabase Dashboard.

## ✅ Step 1: Environment Variables (ALREADY DONE!)

Your `.env` file is already updated with your Supabase credentials.

## Step 2: Set Up Database Tables

1. Go to your Supabase Dashboard: https://supabase.com/dashboard/project/kvtpfhjgiiipqncczpsn
2. Click on **SQL Editor** in the left sidebar
3. Click **New Query**
4. Copy the entire content from `supabase/migrations/20260329_initial_schema.sql`
5. Paste it into the SQL Editor
6. Click **Run** (or press Ctrl+Enter)
7. You should see "Success. No rows returned"

## Step 3: Deploy Edge Functions

### Function 1: get-satellite-ndvi

1. Go to **Edge Functions** in the left sidebar
2. Click **Create a new function**
3. Name: `get-satellite-ndvi`
4. Copy the code from `supabase/functions/get-satellite-ndvi/index.ts`
5. Paste it into the function editor
6. Click **Deploy function**

### Function 2: diagnose-crop

1. Click **Create a new function**
2. Name: `diagnose-crop`
3. Copy the code from `supabase/functions/diagnose-crop/index.ts`
4. Paste it into the function editor
5. Click **Deploy function**

### Function 3: fetch-mandi-rates

1. Click **Create a new function**
2. Name: `fetch-mandi-rates`
3. Copy the code from `supabase/functions/fetch-mandi-rates/index.ts`
4. Paste it into the function editor
5. Click **Deploy function**

## Step 4: Verify Setup

### Check Database Tables:
1. Go to **Database** → **Tables**
2. You should see:
   - `profiles`
   - `crop_health_logs`
   - `diagnosis_logs`

### Check Edge Functions:
1. Go to **Edge Functions**
2. You should see all 3 functions listed with status "Active"

## Step 5: Test Your Application

1. Restart your dev server:
```bash
npm run dev
```

2. Test features:
   - ✅ Crop Health Monitor (should now use real backend)
   - ✅ Diagnosis (should work with your Supabase)
   - ✅ Mandi Rates (should fetch from your backend)

## Troubleshooting

### If Edge Functions show errors:
- Check the function logs in Supabase Dashboard
- Verify the code was copied correctly
- Make sure there are no syntax errors

### If database queries fail:
- Check RLS (Row Level Security) policies are enabled
- Verify tables were created successfully
- Check browser console for errors

### If frontend can't connect:
- Verify `.env` file has correct credentials
- Restart dev server after changing `.env`
- Clear browser cache

## Quick Verification Commands

After setup, test in browser console (F12):

```javascript
// Test Supabase connection
console.log(import.meta.env.VITE_SUPABASE_URL);

// Should show: https://kvtpfhjgiiipqncczpsn.supabase.co
```

## Need Help?

If you encounter any issues:
1. Check Supabase Dashboard → Logs
2. Check browser console (F12) for errors
3. Verify all 3 Edge Functions are deployed
4. Verify database tables exist

---

## Alternative: Use Supabase CLI (If you want to try later)

Download directly from: https://github.com/supabase/cli/releases

1. Download `supabase_windows_amd64.zip`
2. Extract to a folder (e.g., `C:\supabase`)
3. Add to PATH environment variable
4. Restart terminal
5. Run: `supabase --version`

Then you can use CLI commands:
```bash
supabase login
supabase link --project-ref kvtpfhjgiiipqncczpsn
supabase db push
supabase functions deploy get-satellite-ndvi
```

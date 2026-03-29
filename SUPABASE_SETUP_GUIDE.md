# Supabase Setup Guide for AgriLink

## Prerequisites
- Node.js installed
- Your own Supabase account and project

## Step 1: Install Supabase CLI

### Windows (PowerShell):
```powershell
npm install -g supabase
```

### Verify installation:
```bash
supabase --version
```

## Step 2: Update Environment Variables

1. Open `.env` file in the root directory
2. Replace with your Supabase credentials:

```env
VITE_SUPABASE_PROJECT_ID="your-project-id"
VITE_SUPABASE_PUBLISHABLE_KEY="your-anon-public-key"
VITE_SUPABASE_URL="https://your-project-id.supabase.co"
```

Get these values from:
- Supabase Dashboard → Settings → API
- **Project URL**: Copy the URL
- **Anon public key**: Copy the `anon` `public` key

## Step 3: Link Your Supabase Project

```bash
cd AgriLink-main
supabase login
supabase link --project-ref your-project-id
```

You'll need your database password (from Supabase project settings).

## Step 4: Run Database Migrations

```bash
supabase db push
```

This will create all necessary tables in your database.

## Step 5: Deploy Edge Functions

### Deploy the satellite NDVI function:
```bash
supabase functions deploy get-satellite-ndvi
```

### Deploy the crop diagnosis function:
```bash
supabase functions deploy diagnose-crop
```

### Deploy the mandi rates function:
```bash
supabase functions deploy fetch-mandi-rates
```

## Step 6: Set Environment Variables for Edge Functions

If your Edge Functions need environment variables:

```bash
supabase secrets set OPENAI_API_KEY=your-openai-key
```

## Step 7: Test the Setup

1. Restart your development server:
```bash
npm run dev
```

2. Test the Crop Health Monitor feature
3. Test the Diagnosis feature
4. Check Supabase Dashboard → Database → Tables to see data

## Troubleshooting

### Edge Function Errors
- Check logs: `supabase functions logs get-satellite-ndvi`
- Verify deployment: `supabase functions list`

### Database Connection Issues
- Verify credentials in `.env`
- Check Supabase project is active
- Ensure RLS policies are correct

### CORS Errors
- Edge Functions automatically handle CORS
- If issues persist, check function code for corsHeaders

## Alternative: Manual Setup (Without CLI)

If you prefer not to use CLI:

### 1. Run SQL Migration Manually
- Go to Supabase Dashboard → SQL Editor
- Copy content from `supabase/migrations/20260329_initial_schema.sql`
- Run the SQL

### 2. Deploy Edge Functions Manually
- Go to Supabase Dashboard → Edge Functions
- Create new function: `get-satellite-ndvi`
- Copy code from `supabase/functions/get-satellite-ndvi/index.ts`
- Deploy

### 3. Repeat for Other Functions
- `diagnose-crop`
- `fetch-mandi-rates`

## Verify Everything Works

✅ Database tables created
✅ Edge Functions deployed
✅ Frontend connects to your Supabase
✅ Crop Health Monitor works
✅ Diagnosis feature works
✅ Mandi Rates load

## Need Help?

- Supabase Docs: https://supabase.com/docs
- Edge Functions: https://supabase.com/docs/guides/functions
- Database: https://supabase.com/docs/guides/database

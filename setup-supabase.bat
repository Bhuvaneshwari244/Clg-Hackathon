@echo off
echo ========================================
echo AgriLink Supabase Setup Script
echo ========================================
echo.

echo Step 1: Logging into Supabase...
call supabase login
echo.

echo Step 2: Linking to your project...
call supabase link --project-ref kvtpfhjgiiipqncczpsn
echo.

echo Step 3: Pushing database schema...
call supabase db push
echo.

echo Step 4: Deploying Edge Functions...
echo Deploying get-satellite-ndvi...
call supabase functions deploy get-satellite-ndvi
echo.

echo Deploying diagnose-crop...
call supabase functions deploy diagnose-crop
echo.

echo Deploying fetch-mandi-rates...
call supabase functions deploy fetch-mandi-rates
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Restart your dev server: npm run dev
echo 2. Test the Crop Health Monitor
echo 3. Test the Diagnosis feature
echo.
pause

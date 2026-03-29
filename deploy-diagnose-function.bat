@echo off
echo ========================================
echo Deploying All Edge Functions
echo ========================================
echo.

REM Check if Supabase CLI is installed
where supabase >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Supabase CLI is not installed!
    echo.
    echo Please install it first using ONE of these methods:
    echo.
    echo Method 1 - Using npm:
    echo   npm install -g supabase
    echo.
    echo Method 2 - Using Scoop:
    echo   scoop bucket add supabase https://github.com/supabase/scoop-bucket.git
    echo   scoop install supabase
    echo.
    pause
    exit /b 1
)

echo Supabase CLI found!
echo.

REM Login check
echo Checking Supabase login status...
supabase projects list >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo You need to login first!
    echo Running: supabase login
    supabase login
)

echo.
echo ========================================
echo Deploying Functions...
echo ========================================
echo.

cd /d "%~dp0"

echo [1/3] Deploying diagnose-crop...
supabase functions deploy diagnose-crop --project-ref kvtpfhjgiiipqncczpsn
echo.

echo [2/3] Deploying get-satellite-ndvi...
supabase functions deploy get-satellite-ndvi --project-ref kvtpfhjgiiipqncczpsn
echo.

echo [3/3] Deploying fetch-mandi-rates...
supabase functions deploy fetch-mandi-rates --project-ref kvtpfhjgiiipqncczpsn
echo.

echo ========================================
echo Setting Secrets...
echo ========================================
echo.

echo Setting GEMINI_API_KEY...
supabase secrets set GEMINI_API_KEY=AIzaSyCMVpzVi9Sj3AEroi_YbbmZ8Sik6KGIFMY --project-ref kvtpfhjgiiipqncczpsn

echo.
echo ========================================
echo Verifying Secrets...
echo ========================================
supabase secrets list --project-ref kvtpfhjgiiipqncczpsn

echo.
echo ========================================
echo DEPLOYMENT COMPLETE!
echo ========================================
echo.
echo Your app is running at: http://localhost:8081
echo.
echo Test the diagnosis feature:
echo 1. Go to http://localhost:8081
echo 2. Navigate to Diagnosis page
echo 3. Upload an image
echo 4. Click Analyze
echo.

pause

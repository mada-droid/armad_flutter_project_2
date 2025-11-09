@echo off
REM Complete Backend Integration Script for Windows
REM This script completes all remaining integration tasks

echo ========================================
echo  Complete Backend Integration
echo ========================================
echo.

echo Step 1: Updating dependencies...
call flutter pub get
echo.

echo Step 2: Disabling mock data in all datasources...
echo.

REM Update auth datasource
powershell -Command "(Get-Content 'lib\features\auth\data\datasources\auth_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\auth\data\datasources\auth_remote_datasource.dart'"

REM Update job datasource
powershell -Command "(Get-Content 'lib\features\job\data\datasources\job_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\job\data\datasources\job_remote_datasource.dart'"

REM Update user datasource (if exists)
if exist "lib\features\user\data\datasources\user_remote_datasource.dart" (
    powershell -Command "(Get-Content 'lib\features\user\data\datasources\user_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\user\data\datasources\user_remote_datasource.dart'"
)

REM Update chat datasource
if exist "lib\features\chat\data\datasources\chat_remote_datasource.dart" (
    powershell -Command "(Get-Content 'lib\features\chat\data\datasources\chat_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\chat\data\datasources\chat_remote_datasource.dart'"
)

REM Update notification datasource
if exist "lib\features\notification\data\datasources\notification_remote_datasource.dart" (
    powershell -Command "(Get-Content 'lib\features\notification\data\datasources\notification_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\notification\data\datasources\notification_remote_datasource.dart'"
)

REM Update location datasource
if exist "lib\features\location\data\datasources\location_remote_datasource.dart" (
    powershell -Command "(Get-Content 'lib\features\location\data\datasources\location_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\location\data\datasources\location_remote_datasource.dart'"
)

REM Update review datasource
if exist "lib\features\review\data\datasources\review_remote_datasource.dart" (
    powershell -Command "(Get-Content 'lib\features\review\data\datasources\review_remote_datasource.dart') -replace 'useMockData = true', 'useMockData = false' | Set-Content 'lib\features\review\data\datasources\review_remote_datasource.dart'"
)

echo Mock data disabled in all datasources
echo.

echo Step 3: Running code generation...
call flutter pub run build_runner build --delete-conflicting-outputs
echo.

echo Step 4: Analyzing code...
call flutter analyze
echo.

echo ========================================
echo  Integration Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Review any compilation errors above
echo 2. Update Job, Bid, and Rating models manually (see BACKEND_INTEGRATION_STATUS.md)
echo 3. Start backend: cd ..\infrastructure\database ^&^& docker-compose up -d
echo 4. Run app: flutter run
echo.

pause

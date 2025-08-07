@echo off
echo ========================================
echo QA Automation Test Runner
echo ========================================

echo.
echo Available options:
echo 1. Run all tests
echo 2. Run login tests only
echo 3. Run API tests only
echo 4. Run tests with specific browser
echo 5. Generate Allure report
echo 6. Clean and install dependencies
echo.

set /p choice="Enter your choice (1-6): "

if "%choice%"=="1" (
    echo Running all tests...
    mvn clean test
) else if "%choice%"=="2" (
    echo Running login tests only...
    mvn test -Dtest=LoginTest
) else if "%choice%"=="3" (
    echo Running API tests only...
    mvn test -Dtest=ApiTest
) else if "%choice%"=="4" (
    set /p browser="Enter browser (chrome/firefox/edge): "
    echo Running tests with %browser% browser...
    mvn test -Dbrowser=%browser%
) else if "%choice%"=="5" (
    echo Generating Allure report...
    mvn clean test
    mvn allure:report
    echo Report generated in target/allure-report/
) else if "%choice%"=="6" (
    echo Cleaning and installing dependencies...
    mvn clean install
) else (
    echo Invalid choice. Please run the script again.
)

echo.
echo Test execution completed!
pause 
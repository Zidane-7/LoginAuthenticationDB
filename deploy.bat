@echo off
echo Deploying LoginDemo to Tomcat...

REM Build first
call build.bat

REM Deploy to Tomcat
set TOMCAT_HOME=D:\TCET_files\SEM3_expts\Internship_Jan26\Day_4Internship

if exist "%TOMCAT_HOME%\webapps\LoginDemo" rmdir /s /q "%TOMCAT_HOME%\webapps\LoginDemo"
xcopy /E /I /Y build\webapp "%TOMCAT_HOME%\webapps\LoginDemo"

echo.
echo Deployment complete!
echo Access at: http://localhost:8080/LoginDemo/
echo.
pause

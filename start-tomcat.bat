@echo off
set JAVA_HOME=C:\Program Files\Java\jdk-21
set CATALINA_HOME=D:\TCET_files\SEM3_expts\Internship_Jan26\Day_4Internship

echo Starting Tomcat...
call "%CATALINA_HOME%\bin\startup.bat"

echo.
echo Tomcat started!
echo Access at: http://localhost:8080/LoginDemo/
pause

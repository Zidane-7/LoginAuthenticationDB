@echo off
set JAVA_HOME=C:\Program Files\Java\jdk-21
set CATALINA_HOME=D:\TCET_files\SEM3_expts\Internship_Jan26\Day_4Internship

echo Stopping Tomcat...
call "%CATALINA_HOME%\bin\shutdown.bat"
pause

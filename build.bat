@echo off
echo Building LoginDemo...

REM Create build directory
if not exist "build\classes" mkdir build\classes

REM Compile Java files
javac -d build/classes -cp "WebContent/WEB-INF/lib/*;D:/TCET_files/SEM3_expts/Internship_Jan26/Day_4Internship/lib/*" src/com/demo/*.java

if %ERRORLEVEL% NEQ 0 (
    echo Compilation failed!
    pause
    exit /b 1
)

echo Compilation successful!

REM Copy WebContent
xcopy /E /I /Y WebContent build\webapp

REM Copy compiled classes
xcopy /E /I /Y build\classes build\webapp\WEB-INF\classes

echo Build complete!
pause

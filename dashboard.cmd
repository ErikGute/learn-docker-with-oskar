@echo off
rem Startar Kursappen utan att installera den (med ett fonster som visar vad den gor).
rem Vill du ha en ikon i Start-menyn? Dubbelklicka pa installera.cmd i stallet.
chcp 65001 >nul
cd /d "%~dp0"
<<<<<<< HEAD
where py >nul 2>nul && (py -3 verktyg\kursappen\app.py %*) || (python verktyg\kursappen\app.py %*)
=======
set PYTHONIOENCODING=utf-8
set "KURSPYTHON=%LOCALAPPDATA%\KursappenDocker\python\python.exe"
if exist "%KURSPYTHON%" goto kor
where py >nul 2>nul && (set "KURSPYTHON=py") && goto kor
echo Hittar inte Python. Kor installera.cmd forst.
pause
exit /b 1
:kor
"%KURSPYTHON%" verktyg\kursappen\app.py %*
>>>>>>> 748ecaa82a27bbbd39f951a6a4e738e67a4cf563
pause

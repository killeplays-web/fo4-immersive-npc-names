@echo off
rem Local fallback: compile with your own Caprica. Set CAPRICA to its full path if needed.
setlocal EnableExtensions
if not defined CAPRICA set "CAPRICA=Caprica.exe"
set "ROOT=%~dp0"
set "MERGED=%ROOT%pkg\PapyrusImports"
set "OUT=%ROOT%pkg\Data\Scripts"
set "FLG="

if not exist "%ROOT%imports\Base\*.psc" goto missing_imports
if not exist "%ROOT%imports\F4SE\*.psc" goto missing_imports
for /r "%ROOT%imports" %%F in (Institute_Papyrus_Flags.flg) do if exist "%%~fF" set "FLG=%%~fF"

if exist "%MERGED%" rmdir /s /q "%MERGED%"
if not exist "%MERGED%" mkdir "%MERGED%"
if not exist "%OUT%" mkdir "%OUT%"

rem Merge in the same precedence order as CI: vanilla, libraries, F4SE, then mod.
for %%D in (Base Libs F4SE) do (
  if exist "%ROOT%imports\%%D" (
    xcopy "%ROOT%imports\%%D\*" "%MERGED%\" /E /I /Y >nul
    if errorlevel 1 goto fail
  )
)
xcopy "%ROOT%src\*" "%MERGED%\" /E /I /Y >nul
if errorlevel 1 goto fail

for %%S in (INN_Controller.psc INN_ApplyEffect.psc) do (
  if not "%FLG%"=="" (
    "%CAPRICA%" --game fallout4 --import "%MERGED%" --flags "%FLG%" --output "%OUT%" "%MERGED%\%%S" || goto fail
  ) else (
    "%CAPRICA%" --game fallout4 --import "%MERGED%" --output "%OUT%" "%MERGED%\%%S" || goto fail
  )
)
if not exist "%OUT%\INN_Controller.pex" goto fail
if not exist "%OUT%\INN_ApplyEffect.pex" goto fail
if not exist "%OUT%\Source\User" mkdir "%OUT%\Source\User"
copy /y "%ROOT%src\*.psc" "%OUT%\Source\User\" >nul
if errorlevel 1 goto fail
copy /y "%ROOT%Data\*.esp" "%ROOT%pkg\Data\" >nul
if errorlevel 1 goto fail
echo Done: pkg\Data is your installable mod folder.
pause
exit /b 0

:missing_imports
echo Missing imports\Base or imports\F4SE .psc files. See README.md.
pause
exit /b 1

:fail
echo Build FAILED - check the error lines above.
pause
exit /b 1

@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Realm Companion
set "RC_SOURCE=%~dp0Files"
set "RC_DEST=%LOCALAPPDATA%\RealmCompanionApps\2.7.2-dev.36.10-f71a9c4012"
set "RC_HOME=%LOCALAPPDATA%\RealmCompanion"
set "LOG=%RC_HOME%\setup.log"
if not exist "%RC_HOME%" mkdir "%RC_HOME%"
if exist "%RC_DEST%\companion.py" if exist "%RC_DEST%\setup_companion.py" goto ready
if not exist "%RC_SOURCE%" goto missing
echo Preparing Realm Companion for first use. This happens once per version.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $tmp=[IO.Path]::GetTempFileName(); try {$stream=[IO.File]::OpenWrite($tmp); try {foreach ($i in 0..57) {$path=Join-Path $env:RC_SOURCE ('part-{0:D3}' -f $i);$bytes=[IO.File]::ReadAllBytes($path);$stream.Write($bytes,0,$bytes.Length)}} finally {$stream.Dispose()}; if ((Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash -ne 'f71a9c4012af24ae5f93833ca5d38538e7a8d38da8ba8df1cb49189e2b9798e8') {throw 'Damaged download. Download the ZIP again.'}; Add-Type -AssemblyName System.IO.Compression.FileSystem; $stage=$env:RC_DEST+'-'+[guid]::NewGuid(); try {[IO.Compression.ZipFile]::ExtractToDirectory($tmp,$stage); [IO.Directory]::Move($stage,$env:RC_DEST)} finally {if ([IO.Directory]::Exists($stage)) {[IO.Directory]::Delete($stage,$true)}}} finally {[IO.File]::Delete($tmp)}"
if errorlevel 1 goto failed
:ready
pushd "%RC_DEST%" || goto failed
if exist "%LOCALAPPDATA%\Programs\Tesseract-OCR\tesseract.exe" set "REALM_COMPANION_OCR=%LOCALAPPDATA%\Programs\Tesseract-OCR\tesseract.exe"
echo Starting Realm Companion...
echo Realm Companion 2.7.2-dev.36.10-f71a9c4012 %date% %time% >"%LOG%"
set "PYEXE="
for %%V in (312 313 314 311 310 315) do if not defined PYEXE call :runtime "%RC_HOME%\runtime-%%V\Scripts\python.exe"
if defined PYEXE goto launch
call :findpython
if defined PYEXE goto setup
where winget.exe >nul 2>&1
if errorlevel 1 goto missingpython
choice /M "Python is required. Install Python 3.12 for this Windows user"
if errorlevel 2 goto done
winget.exe install --id Python.Python.3.12 -e --source winget --scope user >>"%LOG%" 2>&1
call :findpython
if not defined PYEXE goto missingpython
:setup
"%PYEXE%" -I -c "import sys,os;sys.path.insert(0,os.getcwd());import setup_companion as s;sys.exit(0 if s.run([s.runtime(),s.HERE/'companion.py']) else 1)"
if errorlevel 1 goto failed
goto done
:launch
"%PYEXE%" -E -s companion.py >>"%LOG%" 2>&1
if errorlevel 1 goto failed
:done
popd
exit /b 0
:runtime
if not exist "%~1" exit /b 0
"%~1" -I -c "import tkinter,sqlite3,mss;from PIL import Image,ImageOps" >>"%LOG%" 2>&1
if not errorlevel 1 set "PYEXE=%~1"
exit /b 0
:findpython
for %%V in (312 313 314 311 310 315) do (
 if not defined PYEXE call :probe "%LOCALAPPDATA%\Programs\Python\Python%%V\python.exe"
 if not defined PYEXE call :probe "%ProgramFiles%\Python%%V\python.exe"
)
if defined PYEXE exit /b 0
for /f "delims=" %%P in ('where python.exe 2^>nul ^| findstr /i /v /c:"WindowsApps"') do if not defined PYEXE call :probe "%%P"
if defined PYEXE exit /b 0
where py.exe >nul 2>&1
if errorlevel 1 exit /b 0
for /f "delims=" %%P in ('py -3 -I -c "import sys;print(sys.executable)" 2^>nul') do if not defined PYEXE call :probe "%%P"
exit /b 0
:probe
if not exist "%~1" exit /b 0
"%~1" -I -c "import sys,tkinter,venv,ensurepip;sys.exit(sys.version_info[:2] < (3,10))" >>"%LOG%" 2>&1
if not errorlevel 1 set "PYEXE=%~1"
exit /b 0
:missingpython
echo Python 3.10 or newer with Tk is required. See "%LOG%".
goto failed
:missing
echo Choose Extract All first. Keep Play Realm Companion.bat beside the Files folder.
:failed
echo Cannot open Companion. Check "%LOG%" and the message above.
pause
exit /b 1

@echo off
rem =============================
rem Start PHP built-in server (easy local dev)
rem This script looks for php.exe on PATH and serves the project's webroot.
rem =============================

setlocal enabledelayedexpansion

rem Adjust this relative path if your web root is different
set "ROOT_DIR=%~dp0Online Voting System\voting management system\votesystem\votesystem"

if not exist "%ROOT_DIR%" (
  echo Web root not found: "%ROOT_DIR%"
  echo Please verify the project path inside the repository.
  pause
  exit /b 1
)

rem Try to find php.exe on PATH
set "PHP_EXE="
for /f "delims=" %%p in ('where php 2^>nul') do (
  set "PHP_EXE=%%p"
  goto :found_php
)

:found_php
if defined PHP_EXE (
  echo Using PHP: "%PHP_EXE%"
  pushd "%ROOT_DIR%"
  "%PHP_EXE%" -S localhost:8080
  popd
  exit /b 0
) else (
  echo PHP not found on PATH.
  echo.
  echo Quick options:
  echo 1) Install PHP for Windows and add it to PATH: https://windows.php.net/download/
  echo 2) Download the Thread Safe ZIP, extract it (e.g. C:\php), then run:
  echo    "C:\php\php.exe" -S localhost:8080 -t "%ROOT_DIR%"
  echo.
  echo Example command to run without changing PATH (paste in cmd):
  echo   "C:\path\to\php\php.exe" -S localhost:8080 -t "%ROOT_DIR%"
  pause
  exit /b 1
)

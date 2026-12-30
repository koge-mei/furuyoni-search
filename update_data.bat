@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "$t=[IO.File]::ReadAllText((Join-Path $PWD 'furuyoni_carddata.csv'),[Text.Encoding]::UTF8); [IO.File]::WriteAllText((Join-Path $PWD 'data.js'), 'window.CSV=' + (ConvertTo-Json -InputObject $t) + ';', (New-Object Text.UTF8Encoding $false))"
if errorlevel 1 (echo Failed) else (echo data.js updated)
pause

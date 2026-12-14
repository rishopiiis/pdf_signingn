@echo off
rem Starts PDF Signer on this computer only and opens it in the default browser.
cd /d "%~dp0"
python serve.py 8765
pause

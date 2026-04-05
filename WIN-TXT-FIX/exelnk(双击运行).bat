reg delete HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\FileExts\.exe /f
reg delete HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\FileExts\.lnk /f
reg add HKCU\Software\Classes\.exe /ve /d "exefile" /f
reg add HKCU\Software\Classes\.lnk /ve /d "lnkfile" /f
reg add HKCU\Software\Classes\exefile\shell\open\command /ve  /d "\"%%1\" %%*" /f
reg add HKCU\Software\Classes\exefile\shell\open\command /v "IsolatedCommand" /t reg_sz /d "\"%%1\" %%*" /f
pause

@echo off
set "K=HKCU\Software\Classes\AllFilesystemObjects\shell"

reg delete "%K%\HideItem" /f
reg delete "%K%\UnhideItem" /f

pause

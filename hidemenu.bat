@echo off
set "K=HKCU\Software\Classes\AllFilesystemObjects\shell"

reg add "%K%\HideItem" /ve /d "Hide" /f
reg add "%K%\HideItem\command" /ve /d "attrib.exe +h \"%%1\"" /f

reg add "%K%\UnhideItem" /ve /d "Unhide" /f
reg add "%K%\UnhideItem\command" /ve /d "attrib.exe -h \"%%1\"" /f

reg add "%K%\HideItem" /v MultiSelectModel /d Player /f
reg add "%K%\UnhideItem" /v MultiSelectModel /d Player /f

pause

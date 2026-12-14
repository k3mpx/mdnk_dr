@echo off
setlocal EnableDelayedExpansion
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:menu
cd /d "C:\Program Files (x86)\Steam\steamapps\common\Call of Duty 4\Mods\mdnk_dr"
title Matty's Mod Compiler
echo -------------------------------------------------
echo             Matty's %ESC%[93mMod Compiler%ESC%[0m v1.0
echo -------------------------------------------------
echo This is a simple Compiler for the original
echo Deathrun 1.2 source.
echo Note any issues to my discord: k3mpx
echo -------------------------------------------------
echo.
echo 1. Compile %ESC%[93mIWDs%ESC%[0m
echo 2. Compile %ESC%[96mMod%ESC%[0m
echo 3. Compile %ESC%[93mIWDs%ESC%[0m ^& %ESC%[96mMod%ESC%[0m
echo 4. Move server files to %ESC%[92mCoD4x Server%ESC%[0m
echo.
echo 5. Devmap Mod
echo 6. Run Server (Local)
echo 7. Join Server (Local)
echo.
echo 9. Exit
echo.
set /p name=Make your selection: 

if "%name%"=="1" goto :compile_iwds
if "%name%"=="2" goto :compile_mod
if "%name%"=="3" goto :compile_both
if "%name%"=="4" goto :move_server_files
if "%name%"=="5" goto :devmap_mod
if "%name%"=="6" goto :run_server
if "%name%"=="7" goto :join_server

if "%name%"=="9" goto :exit

echo %ESC%[91mError:%ESC%[0m Invalid selection. Going back to Menu
timeout /t 2 /nobreak >nul
cls
goto :menu

:compile_iwds
echo Compiling %ESC%[93mIWDs%ESC%[0m...

set "compile_iwds_error=0"

timeout /t 2 /nobreak >nul
(
    del deathrun.iwd 2>nul
    del deathrun_sounds.iwd 2>nul

    7za a -r -tzip deathrun.iwd images
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun.iwd weapons
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun.iwd deathrun_readme.txt 
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun.iwd dr_sprays.cfg
    if errorlevel 1 set "compile_iwds_error=1"

    7za a -r -tzip deathrun_sounds.iwd sound
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun_sounds.iwd dr_songs.cfg
    if errorlevel 1 set "compile_iwds_error=1"
)

if "%compile_iwds_error%"=="0" (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[92mSuccessful%ESC%[0m
    goto :compile_iwds_success
) else (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[91mFailed%ESC%[0m
    goto :compile_iwds_failed
)

:compile_iwds_success
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:compile_iwds_failed
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:compile_mod
echo Compiling %ESC%[96mMod%ESC%[0m...

set "compile_mod_error=0"

timeout /t 2 /nobreak >nul
( 
    del mod.ff

    xcopy animtrees ..\..\raw\animtrees /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy braxi ..\..\raw\braxi /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy plugins ..\..\raw\plugins /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy english ..\..\raw\english /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy fx ..\..\raw\fx /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy images ..\..\raw\images /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy maps ..\..\raw\maps /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy material_properties ..\..\raw\material_properties /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy materials ..\..\raw\materials /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy info ..\..\raw\info /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy mp ..\..\raw\mp /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy soundaliases ..\..\raw\soundaliases /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy sound ..\..\raw\sound /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy ui ..\..\raw\ui /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy ui_mp ..\..\raw\ui_mp /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy weapons ..\..\raw\weapons /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy vision ..\..\raw\vision /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xanim ..\..\raw\xanim /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xmodel ..\..\raw\xmodel /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xmodelparts ..\..\raw\xmodelparts /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xmodelsurfs ..\..\raw\xmodelsurfs /SY
    if errorlevel 1 set "compile_mod_error=1"

    copy /Y DeathRun_ReadMe.txt ..\..\raw
    if errorlevel 1 set "compile_mod_error=1"
    copy /Y cleanup.cfg ..\..\raw
    if errorlevel 1 set "compile_mod_error=1"
    copy /Y mod.csv ..\..\zone_source
    if errorlevel 1 set "compile_mod_error=1"
)

cd ..\..\bin
linker_pc.exe -language english -compress -cleanup mod
if errorlevel 1 set "compile_mod_error=1"
cd ..\mods\mdnk_dr
copy ..\..\zone\english\mod.ff
if errorlevel 1 set "compile_mod_error=1"

if "%compile_mod_error%"=="0" (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[92mSuccessful%ESC%[0m
    goto :compile_mod_success
) else (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[91mFailed%ESC%[0m
    goto :compile_mod_failed
)

:compile_mod_success
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:compile_mod_failed
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:compile_both
echo Compiling %ESC%[93mIWDs%ESC%[0m ^& %ESC%[96mMod%ESC%[0m
echo.
timeout /t 1 /nobreak >nul
echo Compiling %ESC%[93mIWDs%ESC%[0m...

goto :compile_both_iwds

:compile_both_iwds
set "compile_iwds_error=0"
timeout /t 2 /nobreak >nul
(
    del deathrun.iwd 2>nul
    del deathrun_sounds.iwd 2>nul

    7za a -r -tzip deathrun.iwd images
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun.iwd weapons
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun.iwd deathrun_readme.txt 
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun.iwd dr_sprays.cfg
    if errorlevel 1 set "compile_iwds_error=1"

    7za a -r -tzip deathrun_sounds.iwd sound
    if errorlevel 1 set "compile_iwds_error=1"
    7za a -r -tzip deathrun_sounds.iwd dr_songs.cfg
    if errorlevel 1 set "compile_iwds_error=1"
)

if "%compile_iwds_error%"=="0" (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[92mSuccessful%ESC%[0m
    goto :compile_both_iwds_success
) else (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[91mFailed%ESC%[0m
    goto :compile_both_iwds_failed
)

:compile_both_iwds_success
goto :compile_both_mod

:compile_both_iwds_failed
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:compile_both_mod
timeout /t 1 /nobreak >nul
echo Compiling %ESC%[96mMod%ESC%[0m...

set "compile_mod_error=0"

timeout /t 2 /nobreak >nul
( 
    del mod.ff

    xcopy animtrees ..\..\raw\animtrees /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy braxi ..\..\raw\braxi /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy plugins ..\..\raw\plugins /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy english ..\..\raw\english /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy fx ..\..\raw\fx /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy images ..\..\raw\images /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy maps ..\..\raw\maps /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy material_properties ..\..\raw\material_properties /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy materials ..\..\raw\materials /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy info ..\..\raw\info /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy mp ..\..\raw\mp /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy soundaliases ..\..\raw\soundaliases /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy sound ..\..\raw\sound /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy ui ..\..\raw\ui /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy ui_mp ..\..\raw\ui_mp /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy weapons ..\..\raw\weapons /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy vision ..\..\raw\vision /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xanim ..\..\raw\xanim /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xmodel ..\..\raw\xmodel /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xmodelparts ..\..\raw\xmodelparts /SY
    if errorlevel 1 set "compile_mod_error=1"
    xcopy xmodelsurfs ..\..\raw\xmodelsurfs /SY
    if errorlevel 1 set "compile_mod_error=1"

    copy /Y DeathRun_ReadMe.txt ..\..\raw
    if errorlevel 1 set "compile_mod_error=1"
    copy /Y cleanup.cfg ..\..\raw
    if errorlevel 1 set "compile_mod_error=1"
    copy /Y mod.csv ..\..\zone_source
    if errorlevel 1 set "compile_mod_error=1"
)

cd ..\..\bin
linker_pc.exe -language english -compress -cleanup mod
if errorlevel 1 set "compile_mod_error=1"
cd ..\mods\mdnk_dr
copy ..\..\zone\english\mod.ff
if errorlevel 1 set "compile_mod_error=1"

if "%compile_mod_error%"=="0" (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[92mSuccessful%ESC%[0m
    goto :compile_both_mod_success
) else (
    timeout /t 1 /nobreak >nul
    echo Compilation %ESC%[91mFailed%ESC%[0m
    goto :compile_both_mod_failed
)

:compile_both_mod_success
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:compile_both_mod_failed
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:move_server_files
echo Moving necessary files to %ESC%[92mCoD4x Server%ESC%[0m...
timeout /t 2 /nobreak >nul

tasklist /FI "IMAGENAME eq cod4x18_dedrun.exe" | find /I "cod4x18_dedrun.exe" >nul

if not errorlevel 1 (
    echo %ESC%[91mError:%ESC%[0m Server is already running. Please close the server before moving files.
    timeout /t 2 /nobreak >nul
    set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
    cls
    goto :menu
)

set "move_server_files_error=0"
cd /d "C:\Program Files (x86)\Steam\steamapps\common\Call of Duty 4\Mods\mdnk_dr"

(
    xcopy deathrun.iwd "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy deathrun_sounds.iwd "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy mod.ff "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy server.cfg "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy deathrun.cfg "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy dr_songs.cfg "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy dr_sprays.cfg "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy cleanup.cfg "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr" /Y
    if errorlevel 1 set "move_server_files_error=1"
    xcopy plugins\* "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server\mods\mdnk_dr\plugins" /E /I /Y
    if errorlevel 1 set "move_server_files_error=1"
)

if "%move_server_files_error%"=="0" (
    timeout /t 1 /nobreak >nul
    echo Moving files %ESC%[92mSuccessful%ESC%[0m
    goto :move_server_files_success
) else (
    timeout /t 1 /nobreak >nul
    echo Moving files %ESC%[91mFailed%ESC%[0m
    goto :move_server_files_failed
)

:move_server_files_success
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:move_server_files_failed
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:devmap_mod
echo Starting %ESC%[93mCall of Duty 4: Modern Warfare%ESC%[0m...
cd ..\..\
start "" iw3mp.exe +set fs_game "mods\mdnk_dr" +set developer 2 +set developer_script 1 +set logfile 2 +set g_gametype "deathrun" +devmap mp_dr_apocalypse
timeout /t 5 /nobreak >nul 
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu

:run_server
echo Starting %ESC%[93mCall of Duty 4: Modern Warfare%ESC%[0m Server...
timeout /t 2 /nobreak >nul

tasklist /FI "IMAGENAME eq cod4x18_dedrun.exe" | find /I "cod4x18_dedrun.exe" >nul

if not errorlevel 1 (
    echo %ESC%[91mError:%ESC%[0m Server is already running. Please close the server before starting a new one.
    timeout /t 2 /nobreak >nul
    set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
    cls
    goto :menu
)

cd /d "C:\Program Files (x86)\Steam\steamapps\common\cod4x-server"  
start "" cod4x18_dedrun.exe +set dedicated 2 +set developer_script 1 +set logfile 2 +set net_port 28960 +set fs_game "mods\mdnk_dr" +set g_gametype "deathrun" +exec server.cfg +map mp_dr_apocalypse

timeout /t 5 >nul 
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu 

:join_server
echo Joining %ESC%[93mCall of Duty 4: Modern Warfare%ESC%[0m Server...
timeout /t 2 /nobreak >nul

tasklist /FI "IMAGENAME eq iw3mp.exe" | find /I "iw3mp.exe" >nul

if not errorlevel 1 (
    echo %ESC%[91mError:%ESC%[0m You are already connected to the server. Please close the game before joining again. 
    timeout /t 2 /nobreak >nul
    set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
    cls
    goto :menu
)

cd /d "C:\Program Files (x86)\Steam\steamapps\common\Call of Duty 4"
start "" iw3mp.exe +connect 127.0.0.1

timeout /t 5 >nul 
echo.
set /p input=Press %ESC%[96mEnter%ESC%[0m to return to Menu
cls
goto :menu 

:exit
exit
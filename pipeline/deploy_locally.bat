@echo off
cls

title Deploy the mod to local mod folder

REM set RootFolder to project root
pushd "%~dp0.."
set "RootFolder=%cd%"

SET SourceFolder=%RootFolder%\src\autocast
SET DestinationFolder=%LocalAppData%\sins2\mods\autocast

SET BuildFolder=%RootFolder%\build\
SET ZipFileDestination=%BuildFolder%\autocast.zip

REM Copy mod files to sins2 mod folder via 'robocopy' with parameters:
REM /E : Copy subdirectories, including empty ones.
REM /R:0 : Number of retries on failed files (0 means no retries).
REM /W:0 : Wait time between retries (0 seconds).
REM /Y : Suppresses prompting to confirm overwriting of existing destination files (though Robocopy usually doesn't prompt anyway).
REM /PURGE : delete dest files/dirs that no longer exist in source

echo Deploying to local mod folder - start
robocopy "%SourceFolder%" "%DestinationFolder%" /E /R:0 /W:0 /PURGE
echo Deploying to local mod folder - end


echo.
echo.


REM Create zip file for mod.io via 'tar' with parameters
REM --create : create or overwrite existing archive
REM --verbose : prints detailed log
REM --format zip --options zip:compression=deflate : explicitly defines archive format and compression
REM --file : target zip file
REM --directory "%SourceFolder%" .  : folder contents to be zipped

echo Creating mod.io zip file - start
mkdir "%BuildFolder%"
tar --create --verbose --format zip --options zip:compression=deflate --file "%ZipFileDestination%" --directory "%SourceFolder%" *
echo Creating mod.io zip file - end
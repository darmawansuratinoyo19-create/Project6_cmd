@echo off
title Advanced Backup
setlocal

set "SOURCE_ROOT=%~dp0Simulasi_Drive"
set "BACKUP_ROOT=%~dp0Advanced_Backup"

:: Format tanggal dan waktu
set "TGL=%date:~-4%-%date:~-7,2%-%date:~-10,2%"
set "JAM=%time:~0,2%"
set "JAM=%JAM: =0%"
set "JAM=%JAM%-%time:~3,2%-%time:~6,2%"

:MENU
cls
echo ==========================================
echo            ADVANCED BACKUP
echo ==========================================
echo   [1] Backup SubfolderA
echo   [2] Backup SubfolderB
echo   [3] Backup SubfolderC
echo   [4] Backup SEMUA folder
echo   [5] Backup folder pilihan sendiri
echo   [0] Keluar
echo ==========================================
set /p PILIH=Pilih menu [0-5]: 

if "%PILIH%"=="1" goto PILIH_A
if "%PILIH%"=="2" goto PILIH_B
if "%PILIH%"=="3" goto PILIH_C
if "%PILIH%"=="4" goto PILIH_SEMUA
if "%PILIH%"=="5" goto PILIH_CUSTOM
if "%PILIH%"=="0" goto KELUAR
echo Pilihan tidak valid!
timeout /t 2 >nul
goto MENU

:PILIH_A
set "SOURCE=%SOURCE_ROOT%\SubfolderA"
set "NAMA=SubfolderA"
goto PROSES

:PILIH_B
set "SOURCE=%SOURCE_ROOT%\SubfolderB"
set "NAMA=SubfolderB"
goto PROSES

:PILIH_C
set "SOURCE=%SOURCE_ROOT%\SubfolderC"
set "NAMA=SubfolderC"
goto PROSES

:PILIH_SEMUA
set "SOURCE=%SOURCE_ROOT%"
set "NAMA=SemuaFolder"
goto PROSES

:PILIH_CUSTOM
set /p SOURCE=Masukkan path folder yang mau di-backup: 
:: Hapus tanda kutip kalau user paste path pakai kutip
set "SOURCE=%SOURCE:"=%"
set "NAMA=Custom"
goto PROSES

:PROSES
if not exist "%SOURCE%" (
    echo.
    echo [ERROR] Folder tidak ditemukan: %SOURCE%
    pause
    goto MENU
)

if not exist "%BACKUP_ROOT%" mkdir "%BACKUP_ROOT%"

set "TUJUAN=%BACKUP_ROOT%\Backup_%NAMA%_%TGL%_%JAM%"
mkdir "%TUJUAN%"

echo.
echo Sumber : %SOURCE%
echo Tujuan : %TUJUAN%
echo.
echo Sedang melakukan backup...
xcopy "%SOURCE%" "%TUJUAN%" /E /I /H /Y

:: Catat ke file log
echo %date% %time% - Backup %NAMA% dari %SOURCE% ke %TUJUAN% >> "%BACKUP_ROOT%\backup_log.txt"

:: Tanya mau di-ZIP atau tidak
echo.
choice /c YN /m "Compress hasil backup menjadi ZIP"
if errorlevel 2 goto SELESAI

powershell -command "Compress-Archive -Path '%TUJUAN%\*' -DestinationPath '%TUJUAN%.zip' -Force"
echo File ZIP berhasil dibuat: %TUJUAN%.zip

:SELESAI
echo.
echo ==========================================
echo         BACKUP TELAH SELESAI
echo ==========================================
echo Log tersimpan di: %BACKUP_ROOT%\backup_log.txt
echo.
pause
goto MENU

:KELUAR
echo Terima kasih, program selesai.
timeout /t 2 >nul
exit /b
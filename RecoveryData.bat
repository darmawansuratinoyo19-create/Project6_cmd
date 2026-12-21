@echo off
:: [1] Aktifkan delayed expansion (untuk variabel di dalam perulangan) dan beri judul
setlocal enabledelayedexpansion
title Recovery PDF dan Dokumen
echo ===============================================
echo       RECOVERY DATA (Just Pdf n Dokumen)
echo ===============================================
echo.

:: [2] Tentukan sumber dan lokasi tujuan
set "SOURCE=%~dp0Simulasi_Drive"
set "TARGET=%~dp0Recovery_Data"

:: [3] Cek apakah folder sumber ada
if not exist "%SOURCE%" (
    echo [ERROR] Folder sumber tidak ditemukan. Jalankan SimulasiDrive.bat dulu.
    pause
    exit /b
)
if not exist "%TARGET%" mkdir "%TARGET%"

:: [4] Atur format tanggal dan waktu
set "TGL=%date:~-4%-%date:~-7,2%-%date:~-10,2%"
set "JAM=%time:~0,2%"
set "JAM=%JAM: =0%"
set "JAM=%JAM%-%time:~3,2%-%time:~6,2%"

:: [5] Atur nama folder hasil dan file log
set "DEST=%TARGET%\Backup_Tertentu_%TGL%_%JAM%"
set "LOG=%TARGET%\RecoveryData_log.txt"

:: [6] Catat waktu mulai
set "T1=%time: =0%"

:: [7] Buat folder tujuan
mkdir "%DEST%"

:: [8] Hitung dulu jumlah file PDF dan dokumen (counter)
set /a TOTAL=0
for /r "%SOURCE%" %%F in (*.pdf *.doc *.docx) do set /a TOTAL+=1

:: [9] Tampilkan jumlah file yang ditemukan
echo ==========================================
echo   BACKUP FILE TERTENTU : PDF dan Dokumen
echo ==========================================
echo Jumlah file ditemukan : %TOTAL%
echo.
if %TOTAL%==0 (
    echo Tidak ada file PDF atau dokumen.
    pause
    exit /b
)

:: [10] Tulis bagian awal log
echo ========================================== >> "%LOG%"
echo BACKUP FILE TERTENTU - %date% %time% >> "%LOG%"
echo Tujuan : %DEST% >> "%LOG%"
echo Total file ditemukan : %TOTAL% >> "%LOG%"
echo ------------------------------------------ >> "%LOG%"

:: [11] Siapkan penghitung proses
set /a NO=0
set /a OKE=0
set /a BEDA=0

:: [12] Perulangan utama: proses setiap file PDF dan dokumen
for /r "%SOURCE%" %%F in (*.pdf *.doc *.docx) do (
    :: [12a] Hitung nomor file, persen, dan gambar progress bar
    set /a NO+=1
    set /a PERSEN=NO*100/TOTAL
    set /a ISI=PERSEN/5
    set "BAR="
    for /l %%i in (1,1,20) do (
        if %%i LEQ !ISI! (set "BAR=!BAR!#") else (set "BAR=!BAR!-")
    )

    :: [12b] Salin file ke folder tujuan
    copy "%%F" "%DEST%\" >nul

    :: [12c] Verifikasi ukuran file sumber dan tujuan
    set "SZ1=%%~zF"
    for %%G in ("%DEST%\%%~nxF") do set "SZ2=%%~zG"

    :: [12d] Verifikasi checksum SHA256 sumber dan tujuan
    for /f "delims=" %%H in ('certutil -hashfile "%%F" SHA256 ^| findstr /v ":"') do set "H1=%%H"
    for /f "delims=" %%H in ('certutil -hashfile "%DEST%\%%~nxF" SHA256 ^| findstr /v ":"') do set "H2=%%H"

    :: [12e] Tentukan status valid atau tidak sama
    set "ST=VALID"
    if not "!SZ1!"=="!SZ2!" set "ST=TIDAK SAMA"
    if not "!H1!"=="!H2!" set "ST=TIDAK SAMA"
    if "!ST!"=="VALID" (set /a OKE+=1) else (set /a BEDA+=1)

    :: [12f] Tampilkan di layar dan catat ke log
    echo [!NO!/%TOTAL%] [!BAR!] !PERSEN!%%  %%~nxF
    echo        ukuran: !SZ1!/!SZ2! byte  verifikasi: !ST!
    echo %%~nxF ^| ukuran !SZ1!/!SZ2! byte ^| SHA256 !H1:~0,16! ^| !ST! >> "%LOG%"
)

:: [13] Kompres hasil backup menjadi file ZIP
echo.
echo Membuat file ZIP...
powershell -NoProfile -command "Compress-Archive -Path '%DEST%\*' -DestinationPath '%DEST%.zip' -Force"

:: [14] Hitung total waktu proses
set "T2=%time: =0%"
call :HITUNG

:: [15] Tulis bagian akhir log
echo ------------------------------------------ >> "%LOG%"
echo Total file   : %TOTAL% >> "%LOG%"
echo Valid        : %OKE% >> "%LOG%"
echo Tidak sama   : %BEDA% >> "%LOG%"
echo Total waktu  : %DET%,%CS% detik >> "%LOG%"
echo ========================================== >> "%LOG%"
echo. >> "%LOG%"

:: [16] Tampilkan bahwa backup telah selesai
echo.
echo ==========================================
echo           BACKUP TELAH SELESAI
echo ==========================================
echo Total file   : %TOTAL%
echo Valid        : %OKE%
echo Tidak sama   : %BEDA%
echo Total waktu  : %DET%,%CS% detik
echo Folder       : %DEST%
echo ZIP          : %DEST%.zip
echo Log          : %LOG%
echo.
pause
exit /b

:: [17] Subrutin penghitung selisih waktu
:HITUNG
for /f "tokens=1-4 delims=:.," %%a in ("%T1%") do set /a "S1=(1%%a-100)*360000+(1%%b-100)*6000+(1%%c-100)*100+(1%%d-100)"
for /f "tokens=1-4 delims=:.," %%a in ("%T2%") do set /a "S2=(1%%a-100)*360000+(1%%b-100)*6000+(1%%c-100)*100+(1%%d-100)"
set /a DUR=S2-S1
if %DUR% LSS 0 set /a DUR+=8640000
set /a DET=DUR/100
set /a CS=DUR%%100
if %CS% LSS 10 set "CS=0%CS%"
exit /b

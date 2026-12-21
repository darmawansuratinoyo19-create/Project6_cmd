@echo off
:: [1] Beri judul jendela
title Simulasi Data Recovery
echo ===============================================
echo               PROCESS RECOVERY DATA
echo ===============================================
echo.

:: [2] Tentukan sumber, lokasi tujuan, dan lokasi file log
set "SOURCE=%~dp0Simulasi_Drive"
set "TARGET=%~dp0Recovery_Data"
set "LOG=%TARGET%\recovery_log.txt"

:: [3] Cek apakah folder sumber ada
if not exist "%SOURCE%" (
    echo [ERROR] Folder sumber tidak ditemukan. Jalankan SimulasiDrive.bat dulu.
    pause
    exit /b
)

:: [4] Buat folder utama recovery jika belum ada
if not exist "%TARGET%" mkdir "%TARGET%"

:: [5] Atur format tanggal dan waktu, hilangkan spasi pada jam
set "TGL=%date:~-4%-%date:~-7,2%-%date:~-10,2%"
set "JAM=%time:~0,2%"
set "JAM=%JAM: =0%"
set "JAM=%JAM%-%time:~3,2%-%time:~6,2%"

:: [6] Atur lokasi folder recovery (nama berisi tanggal dan jam)
set "FOLDER_RECOVERY=%TARGET%\Recovery_%TGL%_%JAM%"

:: [7] Catat waktu mulai
set "T1=%time: =0%"

:: [8] Tulis bagian awal log
echo ========================================== >> "%LOG%"
echo RECOVERY LOG >> "%LOG%"
echo Mulai   : %date% %time% >> "%LOG%"
echo Sumber  : %SOURCE% >> "%LOG%"
echo Tujuan  : %FOLDER_RECOVERY% >> "%LOG%"
echo ------------------------------------------ >> "%LOG%"

:: [9] Buat folder tujuan recovery
mkdir "%FOLDER_RECOVERY%"

:: [10] Proses menyalin file dari sumber ke tujuan dengan xcopy
echo Memulai proses recovery...
xcopy "%SOURCE%" "%FOLDER_RECOVERY%" /E /I /H /Y > "%TEMP%\xcopy_out.txt"
set "ERR=%errorlevel%"

:: [11] Tampilkan hasil di layar, simpan ke log, dan tentukan status
type "%TEMP%\xcopy_out.txt"
type "%TEMP%\xcopy_out.txt" >> "%LOG%"
del "%TEMP%\xcopy_out.txt"
if "%ERR%"=="0" (set "STATUS=BERHASIL") else (set "STATUS=GAGAL, kode %ERR%")

:: [12] Verifikasi: hitung jumlah file dan total ukuran di sumber
set /a N1=0
set /a B1=0
for /r "%SOURCE%" %%F in (*) do (
    set /a N1+=1
    set /a B1+=%%~zF
)

:: [13] Verifikasi: hitung jumlah file dan total ukuran di hasil recovery
set /a N2=0
set /a B2=0
for /r "%FOLDER_RECOVERY%" %%F in (*) do (
    set /a N2+=1
    set /a B2+=%%~zF
)

:: [14] Bandingkan sumber dan hasil recovery
set "VERIF=LENGKAP - jumlah file dan ukuran sama"
if not "%N1%"=="%N2%" set "VERIF=ADA YANG KURANG - jumlah file berbeda"
if not "%B1%"=="%B2%" set "VERIF=ADA YANG BERBEDA - ukuran total berbeda"

:: [15] Hitung total waktu proses
set "T2=%time: =0%"
call :HITUNG

:: [16] Tulis bagian akhir log
echo ------------------------------------------ >> "%LOG%"
echo Verifikasi  : %VERIF% >> "%LOG%"
echo Sumber      : %N1% file, %B1% byte >> "%LOG%"
echo Hasil       : %N2% file, %B2% byte >> "%LOG%"
echo Selesai     : %date% %time% >> "%LOG%"
echo Status      : %STATUS% >> "%LOG%"
echo Total waktu : %DET%,%CS% detik >> "%LOG%"
echo ========================================== >> "%LOG%"
echo. >> "%LOG%"

:: [17] Tampilkan bahwa recovery telah selesai
echo.
echo ==========================================
echo        RECOVERY DATA TELAH SELESAI
echo ==========================================
echo Status      : %STATUS%
echo Verifikasi  : %VERIF%
echo Sumber      : %N1% file, %B1% byte
echo Hasil       : %N2% file, %B2% byte
echo Total waktu : %DET%,%CS% detik
echo Log         : %LOG%
echo.
pause
exit /b

:: [18] Subrutin penghitung selisih waktu mulai dan selesai
:HITUNG
for /f "tokens=1-4 delims=:.," %%a in ("%T1%") do set /a "S1=(1%%a-100)*360000+(1%%b-100)*6000+(1%%c-100)*100+(1%%d-100)"
for /f "tokens=1-4 delims=:.," %%a in ("%T2%") do set /a "S2=(1%%a-100)*360000+(1%%b-100)*6000+(1%%c-100)*100+(1%%d-100)"
set /a DUR=S2-S1
if %DUR% LSS 0 set /a DUR+=8640000
set /a DET=DUR/100
set /a CS=DUR%%100
if %CS% LSS 10 set "CS=0%CS%"
exit /b

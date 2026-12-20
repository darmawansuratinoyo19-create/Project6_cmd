@echo off
echo ===============================================
echo               PROCESS RECOVERY DATA
echo ===============================================
echo.

:: 1. Menentukan sumber
set "SOURCE=%~dp0Simulasi_Drive"

:: 2. Menentukan lokasi tujuan
set "TARGET=%~dp0Recovery_Data"

:: 3. Membuat folder utama recovery jika belum ada
if not exist "%TARGET%" mkdir "%TARGET%"

:: 4. Mengatur format tanggal dan waktu (YYYY-MM-DD dan HH-MM-SS)
set "TGL=%date:~-4%-%date:~-7,2%-%date:~-10,2%"
set "JAM=%time:~0,2%"

:: Hilangkan spasi pada jam (contoh " 9" menjadi "09")
set "JAM=%JAM: =0%"
set "JAM=%JAM%-%time:~3,2%-%time:~6,2%"

:: 5. Mengatur lokasi folder recovery (nama = tanggal + jam)
set "FOLDER_RECOVERY=%TARGET%\Recovery_%TGL%_%JAM%"

:: 6. Membuat folder tujuan recovery
mkdir "%FOLDER_RECOVERY%"

:: 7. Proses menyalin file dari sumber ke tujuan
echo.
echo Memulai proses recovery...
echo Sumber : %SOURCE%
echo Tujuan : %FOLDER_RECOVERY%
echo.

:: 8. Menyalin isi folder memakai XCOPY
xcopy "%SOURCE%" "%FOLDER_RECOVERY%" /E /I /H /Y

:: 9. Tampilan recovery selesai
echo.
echo ==========================================
echo        RECOVERY DATA TELAH SELESAI
echo ==========================================
echo Data tersimpan di: %FOLDER_RECOVERY%
echo.
pause

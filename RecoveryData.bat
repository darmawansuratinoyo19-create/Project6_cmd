@echo off

title Recovery PDF dan Dokumen
echo ===============================================
echo       RECOVERY DATA (Just Pdf n Dokumen)
echo ===============================================
echo.


set "SOURCE=%~dp0Simulasi_Drive"
set "TARGET=%~dp0Recovery_Data"

if not exist "%SOURCE%" (
    echo [ERROR] Folder sumber tidak ditemukan: %SOURCE%
    pause
    exit /b
)

if not exist "%TARGET%" mkdir "%TARGET%"

:: Format tanggal dan waktu
set "TGL=%date:~-4%-%date:~-7,2%-%date:~-10,2%"
set "JAM=%time:~0,2%"
set "JAM=%JAM: =0%"
set "JAM=%JAM%-%time:~3,2%-%time:~6,2%"

set "FOLDER_RECOVERY=%TARGET%\Recovery_PDF_Dokumen_%TGL%_%JAM%"
mkdir "%FOLDER_RECOVERY%"

:: ---- Menghitung jumlah file PDF dan dokumen sebelum proses ----
set /a JUMLAH=0
for /r "%SOURCE%" %%F in (*.pdf *.doc *.docx) do set /a JUMLAH+=1

echo.
echo ==========================================
echo   Jumlah file PDF dan dokumen ditemukan: %JUMLAH%
echo ==========================================
echo.

if %JUMLAH%==0 (
    echo Tidak ada file PDF atau dokumen untuk di-recovery.
    pause
    exit /b
)

:: ---- Proses recovery (hanya PDF dan dokumen) ----
echo Memulai proses recovery data...
set /a TERSALIN=0
for /r "%SOURCE%" %%F in (*.pdf *.doc *.docx) do (
    copy "%%F" "%FOLDER_RECOVERY%\" >nul
    set /a TERSALIN+=1
    echo Menyalin: %%~nxF
)

:: ---- Membuat file ZIP dari hasil recovery ----
echo.
echo Membuat file ZIP...
powershell -command "Compress-Archive -Path '%FOLDER_RECOVERY%\*' -DestinationPath '%FOLDER_RECOVERY%.zip' -Force"

echo.
echo ==========================================
echo        RECOVERY DATA TELAH SELESAI
echo ==========================================
echo Folder : %FOLDER_RECOVERY%
echo ZIP    : %FOLDER_RECOVERY%.zip
echo.
pause

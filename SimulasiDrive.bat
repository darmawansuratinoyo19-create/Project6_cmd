@echo off
title SETUP SIMULASI DATA RECOVERY
echo ===========================================
echo         MEMBUAT SIMULASI DRIVE
echo ===========================================
echo.

:: Mengatur lokasi ke Desktop
cd /d "%~dp0"

:: Membuat folder utama
echo Membuat folder utama SimulasiDrive...
if not exist "Simulasi_Drive" mkdir "Simulasi_Drive"

echo Membuat struktur folder dan file...
echo.

:: Membuat subfolder
echo Membuat Beberapa Folder_%%i ...
mkdir "Simulasi_Drive\SubfolderA" 2>nul
mkdir "Simulasi_Drive\SubfolderB" 2>nul
mkdir "Simulasi_Drive\SubfolderC" 2>nul

:: Membuat file di dalam SubfolderA
echo PDF dummy file > "Simulasi_Drive\SubfolderA\dokumenA.pdf"
echo Membuat Suatu Dokumen A_%%i ...
echo CSV dummy file > "Simulasi_Drive\SubfolderA\dataA.csv"
echo Membuat Suatu Data A_%%i ...
echo TXT dummy file > "Simulasi_Drive\SubfolderA\catatanA.txt"
echo Membuat Suatu Catatan A_%%i ...
echo DOCX dummy file > "Simulasi_Drive\SubfolderA\laporanA.docx"
echo Membuat Suatu Laporan A_%%i ...
echo BAT dummy file > "Simulasi_Drive\SubfolderA\aplikasiA.bat"
echo Membuat Suatu Aplikasi A_%%i ...

:: Membuat file di dalam SubfolderB
echo PDF dummy file > "Simulasi_Drive\SubfolderB\dokumenB.pdf"
echo Membuat Suatu Dokumen B_%%i ...
echo CSV dummy file > "Simulasi_Drive\SubfolderB\dataB.csv"
echo Membuat Suatu Data B_%%i ...
echo TXT dummy file > "Simulasi_Drive\SubfolderB\catatanB.txt"
echo Membuat Suatu Catatan B_%%i ...
echo DOCX dummy file > "Simulasi_Drive\SubfolderB\laporanB.docx"
echo Membuat Suatu Laporan B_%%i ...
echo BAT dummy file > "Simulasi_Drive\SubfolderB\aplikasiB.bat"
echo Membuat Suatu Aplikasi B_%%i ...

:: Membuat file di dalam SubfolderC
echo PDF dummy file > "Simulasi_Drive\SubfolderC\dokumenC.pdf"
echo Membuat Suatu Dokumen C_%%i ...
echo CSV dummy file > "Simulasi_Drive\SubfolderC\dataC.csv"
echo Membuat Suatu Data C_%%i ...
echo TXT dummy file > "Simulasi_Drive\SubfolderC\catatanC.txt"
echo Membuat Suatu Catatan C_%%i ...
echo DOCX dummy file > "Simulasi_Drive\SubfolderC\laporanC.docx"
echo Membuat Suatu Laporan C_%%i ...
echo BAT dummy file > "Simulasi_Drive\SubfolderC\aplikasiC.bat"
echo Membuat Suatu Aplikasi C_%%i ...

:: Membuat file di luar subfolder (langsung di folder utama)
echo Ini adalah file utama > "Simulasi_Drive\fileUtama.txt"
echo Catatan penting > "Simulasi_Drive\catatan.pdf"

:: Tampilan setup selesai
echo.
echo ==========================================
echo   SETUP DATA RECOVERY TELAH SELESAI
echo ==========================================
echo Folder "Simulasi_Drive" sudah dibuat di Desktop.
echo.
pause

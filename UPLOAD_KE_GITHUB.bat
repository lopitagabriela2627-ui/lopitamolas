@echo off
setlocal
cd /d "%~dp0"
title Upload Proyek UTS DAM ke GitHub

echo ================================================
echo  UPLOAD PROYEK UTS DAM KE GITHUB
echo  Repository: lopitagabriela2627-ui/lopitamolas
echo ================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo Git belum terpasang di komputer ini.
  echo Instal Git for Windows dari https://git-scm.com/download/win
  echo Setelah instalasi selesai, jalankan file ini lagi.
  echo.
  pause
  exit /b 1
)

if not exist ".git" (
  git init -b main
  if errorlevel 1 goto :error
)

git branch -M main
if errorlevel 1 goto :error

git remote get-url origin >nul 2>nul
if errorlevel 1 (
  git remote add origin https://github.com/lopitagabriela2627-ui/lopitamolas.git
) else (
  git remote set-url origin https://github.com/lopitagabriela2627-ui/lopitamolas.git
)
if errorlevel 1 goto :error

REM Identitas commit menggunakan alamat noreply GitHub, tidak memerlukan email pribadi.
git config user.name "lopitagabriela2627-ui"
git config user.email "339899783+lopitagabriela2627-ui@users.noreply.github.com"

git add .
if errorlevel 1 goto :error

git diff --cached --quiet
if errorlevel 1 (
  git commit -m "Upload proyek UTS DAM 2501010326"
  if errorlevel 1 goto :error
) else (
  echo Tidak ada perubahan baru untuk di-commit.
)

echo.
echo Mengirim file ke GitHub...
git push -u origin main
if errorlevel 1 goto :error

echo.
echo ================================================
echo BERHASIL! Proyek sudah dikirim ke GitHub.
echo Buka: https://github.com/lopitagabriela2627-ui/lopitamolas
echo ================================================
start "" "https://github.com/lopitagabriela2627-ui/lopitamolas"
pause
exit /b 0

:error
echo.
echo Upload belum berhasil. Periksa pesan error di atas.
echo Jika diminta login, selesaikan autentikasi GitHub di browser.
echo Pastikan akun GitHub yang login memiliki akses ke repository.
echo.
pause
exit /b 1

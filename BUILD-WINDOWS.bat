@echo off
chcp 65001 >nul
title Build Velix Client
echo =====================================
echo       BUILD VELIX CLIENT - 1.21.11
echo =====================================
where java >nul 2>nul
if errorlevel 1 (
  echo [LOI] Chua cai Java 21. Hay cai JDK 21 truoc.
  pause
  exit /b 1
)
where gradle >nul 2>nul
if errorlevel 1 (
  echo [LOI] May chua co Gradle trong PATH.
  echo Hay cai Gradle 9.2.1, sau do chay lai file nay.
  pause
  exit /b 1
)
gradle build --no-daemon
if errorlevel 1 (
  echo [LOI] Build that bai. Kiem tra loi Gradle phia tren.
  pause
  exit /b 1
)
echo.
echo BUILD THANH CONG. File JAR nam trong build\libs\
explorer build\libs
pause

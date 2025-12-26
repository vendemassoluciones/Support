@echo off
:: --- SCRIPT DE INSTALACIÓN AUTOMÁTICA ---
:: Requiere: Ejecutar como Administrador

echo Verificando permisos de administrador...
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [OK] Permisos confirmados.
) else (
    echo [ERROR] Por favor, ejecuta este archivo como ADMINISTRADOR.
    pause
    exit /b
)

set "TEMP_DIR=%TEMP%\InstaladorFeche"
if not exist "%TEMP_DIR%" mkdir "%TEMP_DIR%"

echo.
echo 1. Descargando .NET Framework 4.8...
:: URL oficial del instalador offline de Microsoft
curl -L -o "%TEMP_DIR%\dotnet48.exe" "https://go.microsoft.com/fwlink/?linkid=2088631"

echo 2. Descargando Visual C++ Redistributable x86 (2015-2022)...
:: URL oficial del redistribuible x86
curl -L -o "%TEMP_DIR%\vcredist_x86.exe" "https://aka.ms/vs/17/release/vc_redist.x86.exe"

echo.
echo 3. Instalando .NET Framework 4.8 (Esto puede tardar unos minutos)...
echo Por favor, no cierres la ventana.
start /wait "" "%TEMP_DIR%\dotnet48.exe" /q /norestart

echo 4. Instalando Visual C++ Redistributable x86...
start /wait "" "%TEMP_DIR%\vcredist_x86.exe" /install /quiet /norestart

echo.
echo ---------------------------------------------------------
echo ✅ PROCESO FINALIZADO CORRECTAMENTE
echo ---------------------------------------------------------
echo Se recomienda reiniciar la PC para aplicar los cambios.
pause

:: Limpieza de archivos temporales (opcional)
del /q "%TEMP_DIR%\dotnet48.exe"
del /q "%TEMP_DIR%\vcredist_x86.exe"
rmdir "%TEMP_DIR%"
exit

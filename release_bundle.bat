@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   AGOT - House Traditions Compatibility
echo           Release Bundle Creator
echo ========================================

:: Define o diretório de destino no diretório pai
set "SOURCE_DIR=%~dp0"
set "PARENT_DIR=%~dp0.."
set "TARGET_DIR=%PARENT_DIR%\AGOT - House Traditions Compatch"

echo.
echo Diretório fonte: %SOURCE_DIR%
echo Diretório destino: %TARGET_DIR%
echo.

:: Cria ou sobrescreve o diretório de destino
if exist "%TARGET_DIR%" (
    echo Removendo diretório existente...
    rmdir /s /q "%TARGET_DIR%"
    if errorlevel 1 (
        echo ERRO: Não foi possível remover o diretório existente.
        pause
        exit /b 1
    )
)

echo Criando diretório de destino...
mkdir "%TARGET_DIR%"
if errorlevel 1 (
    echo ERRO: Não foi possível criar o diretório de destino.
    pause
    exit /b 1
)

echo Copiando arquivos...
:: Copia todos os arquivos e pastas, exceto os excluídos
for %%F in ("%SOURCE_DIR%\*") do (
    if /i not "%%~nxF"=="release_bundle.bat" (
        echo Copiando arquivo: %%~nxF
        copy "%%F" "%TARGET_DIR%\%%~nxF" >nul
        if errorlevel 1 (
            echo AVISO: Erro ao copiar %%~nxF
        )
    )
)

:: Copia pastas, exceto .git
for /d %%D in ("%SOURCE_DIR%\*") do (
    if /i not "%%~nxD"==".git" (
        echo Copiando pasta: %%~nxD
        xcopy "%%D" "%TARGET_DIR%\%%~nxD" /e /i /h /y >nul
        if errorlevel 1 (
            echo AVISO: Erro ao copiar pasta %%~nxD
        )
    )
)

echo.
echo ========================================
echo Bundle criado com sucesso em:
echo %TARGET_DIR%
echo ========================================
echo.
pause
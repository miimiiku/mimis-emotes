@echo off
setlocal
pushd "%~dp0" || exit /b 1
where cl.exe >nul 2>&1
if errorlevel 1 (
    call :setup
    if errorlevel 1 (
        popd
        exit /b 1
    )
)
if not exist out mkdir out
cl.exe /nologo /std:c++20 /EHsc /O2 /W4 /Fe:out\ewan-check.exe /Fo:out\ewan-check.obj ewan-check.cpp
set "result=%errorlevel%"
popd
exit /b %result%

:setup
set "vswhere=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%vswhere%" (
    echo Visual Studio 2022 with Desktop development with C++ is required.
    exit /b 1
)
set "install="
for /f "usebackq delims=" %%I in (`"%vswhere%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "install=%%I"
if not defined install (
    echo Visual Studio C++ tools were not found.
    exit /b 1
)
call "%install%\VC\Auxiliary\Build\vcvars64.bat"
exit /b %errorlevel%

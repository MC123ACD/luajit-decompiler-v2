@echo off
setlocal
call "D:\Program Files\Visual Studio\VC\Auxiliary\Build\vcvars64.bat" >nul
cd /d "%~dp0"
if not exist build mkdir build
cl /nologo /std:c++20 /O2 /J /EHsc /W0 /DNDEBUG /Fobuild\ /Fe:build\luajit-decompiler-v2.exe main.cpp ast\ast.cpp bytecode\bytecode.cpp bytecode\prototype.cpp lua\lua.cpp /link user32.lib shlwapi.lib comdlg32.lib
if errorlevel 1 exit /b 1
echo BUILD_OK

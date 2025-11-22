@echo off
echo 正在打包 Web 版本...
echo.

REM 检查是否存在 HBuilderX CLI
where hbuilderx >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到 HBuilderX CLI
    echo 请使用 HBuilderX 菜单: 发行 -> 网站-H5 -> 打包为 Web
    echo 或者安装 HBuilderX CLI
    pause
    exit /b 1
)

REM 使用 HBuilderX CLI 打包
hbuilderx --build web

if %errorlevel% equ 0 (
    echo.
    echo 打包成功！
    echo 输出目录: unpackage\dist\build\web
    echo.
    echo 可以直接打开 unpackage\dist\build\web\index.html 文件
) else (
    echo.
    echo 打包失败，请检查错误信息
)

pause


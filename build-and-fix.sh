#!/bin/bash

echo "========================================"
echo "  项目打包并修复路径（支持直接打开）"
echo "========================================"
echo ""

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "警告: 未找到 Node.js"
    echo "路径修复功能需要 Node.js"
    echo "请访问 https://nodejs.org 安装 Node.js"
    echo ""
    echo "继续打包（不修复路径）..."
    echo ""
fi

# 打包项目
echo "[1/2] 正在打包 Web 版本..."
echo ""

# 检查是否存在 HBuilderX CLI
if ! command -v hbuilderx &> /dev/null; then
    echo "错误: 未找到 HBuilderX CLI"
    echo ""
    echo "请使用 HBuilderX 菜单手动打包:"
    echo "  发行 -> 网站-H5 -> 打包为 Web"
    echo ""
    echo "打包完成后，运行 ./fix-web-paths.sh 修复路径"
    exit 1
fi

hbuilderx --build web

if [ $? -ne 0 ]; then
    echo ""
    echo "打包失败，请检查错误信息"
    exit 1
fi

echo ""
echo "[2/2] 正在修复路径（支持直接打开）..."
echo ""

# 修复路径
if [ -f "fix-web-paths.js" ]; then
    node fix-web-paths.js
    if [ $? -eq 0 ]; then
        echo ""
        echo "========================================"
        echo "  打包完成！"
        echo "========================================"
        echo ""
        echo "输出目录: unpackage/dist/build/web"
        echo ""
        echo "可以直接打开 unpackage/dist/build/web/index.html"
        echo ""
    else
        echo ""
        echo "警告: 路径修复失败"
        echo "请手动运行: node fix-web-paths.js"
        echo ""
    fi
else
    echo "警告: 找不到 fix-web-paths.js"
    echo "请手动运行路径修复脚本"
    echo ""
fi


#!/bin/bash

echo "正在修复 Web 打包文件的路径..."
echo ""

node fix-web-paths.js

if [ $? -eq 0 ]; then
    echo ""
    echo "修复完成！现在可以直接打开 unpackage/dist/build/web/index.html"
else
    echo ""
    echo "修复失败，请检查错误信息"
    echo "如果提示找不到 node，请先安装 Node.js"
    exit 1
fi


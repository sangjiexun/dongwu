/**
 * 修复打包后的 Web 文件路径，将绝对路径改为相对路径
 * 使 index.html 可以直接打开运行
 */

const fs = require('fs');
const path = require('path');

const webDistPath = path.join(__dirname, 'unpackage', 'dist', 'build', 'web');
const indexHtmlPath = path.join(webDistPath, 'index.html');

console.log('正在修复 Web 打包文件的路径...');

if (!fs.existsSync(indexHtmlPath)) {
    console.error('错误: 找不到 index.html 文件');
    console.error('请先打包项目: 发行 -> 网站-H5 -> 打包为 Web');
    process.exit(1);
}

try {
    // 读取 index.html
    let htmlContent = fs.readFileSync(indexHtmlPath, 'utf8');
    const originalContent = htmlContent;
    
    // 将绝对路径改为相对路径
    // 替换所有 href="/..." 为 href="./..."
    htmlContent = htmlContent.replace(/href="\/([^"]+)"/g, 'href="./$1"');
    
    // 替换所有 src="/..." 为 src="./..."
    htmlContent = htmlContent.replace(/src="\/([^"]+)"/g, 'src="./$1"');
    
    // 处理 crossorigin 属性的情况
    htmlContent = htmlContent.replace(/crossorigin src="\/([^"]+)"/g, 'crossorigin src="./$1"');
    htmlContent = htmlContent.replace(/crossorigin href="\/([^"]+)"/g, 'crossorigin href="./$1"');
    
    // 确保 base 标签设置为相对路径
    if (!htmlContent.includes('<base')) {
        // 在 head 标签内添加 base 标签
        htmlContent = htmlContent.replace(
            /<head>/,
            '<head>\n\t\t<base href="./">'
        );
    } else {
        // 如果已有 base 标签，确保它是相对路径
        htmlContent = htmlContent.replace(
            /<base[^>]*href=["'][^"']*["'][^>]*>/i,
            '<base href="./">'
        );
    }
    
    if (htmlContent !== originalContent) {
        // 保存修改后的文件
        fs.writeFileSync(indexHtmlPath, htmlContent, 'utf8');
        console.log('✓ 已修复路径');
    } else {
        console.log('✓ 路径已经是相对路径，无需修复');
    }
    
    console.log('✓ 路径修复完成！');
    console.log(`✓ 文件位置: ${indexHtmlPath}`);
    console.log('');
    console.log('现在可以直接打开 index.html 文件了！');
    
} catch (error) {
    console.error('修复失败:', error.message);
    process.exit(1);
}


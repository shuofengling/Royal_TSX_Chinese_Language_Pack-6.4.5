#!/bin/bash
# Royal TSX 中文汉化包安装脚本（适配 6.4.x）
# 插件语言文件在 6.x 中位于 Contents/Frameworks/<Plugin>.framework/Versions/A/Resources/

set -e

readonly min_support_version="6.0.0"
readonly max_support_version="6.9.9"

base_path=$(cd "$(dirname "$0")" || exit; pwd)
cd "$base_path" || exit

main_app_path=""
if [ -d "/Applications/Royal TSX.app" ]; then
    main_app_path="/Applications/Royal TSX.app"
elif [ -d "$HOME/Applications/Royal TSX.app" ]; then
    main_app_path="$HOME/Applications/Royal TSX.app"
else
    echo -e "\033[31m未找到 Royal TSX 主程序!\033[0m"
    exit 1
fi

version=$(defaults read "$main_app_path/Contents/Info.plist" CFBundleShortVersionString)
echo "当前安装的版本为: ${version}"

if [[ "$version" < "$min_support_version" || "$version" > "$max_support_version" ]]; then
    echo -e "\033[33m警告: 本汉化包针对 6.0.0 ~ 6.9.9 设计，当前版本 ${version} 可能不完全适配。\033[0m"
    read -r -p "是否继续? (y/N) " ans
    [[ "$ans" == "y" || "$ans" == "Y" ]] || exit 1
fi

# 检查程序是否运行
if pgrep -f "Royal TSX.app/Contents/MacOS/RoyalTSX" >/dev/null; then
    echo -e "\033[33mRoyal TSX 正在运行，请先退出程序后再执行本脚本。\033[0m"
    exit 1
fi

framework_path="$main_app_path/Contents/Frameworks/RoyalTSXNativeUI.framework/Versions/A"
backup_root="$HOME/RoyalTSX_zh_backup/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$backup_root"

# 1. 主程序
echo "==> 汉化主程序"
cp -R "Main Application/." "$main_app_path/Contents/Resources/"
echo "    完成"

# 2. 插件中心
echo "==> 汉化插件中心"
mkdir -p "$backup_root/PluginGallery/js"
cp -f "$framework_path/Resources/PluginGallery/index.html" "$backup_root/PluginGallery/" 2>/dev/null || true
cp -f "$framework_path/Resources/PluginGallery/js/pluginGallery.js" "$backup_root/PluginGallery/js/" 2>/dev/null || true
cp -Rf "PluginGallery/." "$framework_path/Resources/PluginGallery/"
echo "    完成"

# 3. 入门简介
echo "==> 汉化入门简介"
mkdir -p "$backup_root/GettingStarted"
cp -f "$framework_path/Resources/GettingStarted/index.htm" "$backup_root/GettingStarted/" 2>/dev/null || true
cp -Rf "GettingStarted/." "$framework_path/Resources/GettingStarted/"
echo "    完成"

# 4. 插件
echo "==> 汉化插件"
installed_dir="$HOME/Library/Application Support/Royal TSX/Plugins/Installed"
count=0
for src in Plugins/*.plugin; do
    uuid=$(basename "$src" .plugin)
    target="$installed_dir/$uuid.plugin"
    if [ -d "$target" ]; then
        cp -Rf "$src/Contents/." "$target/Contents/"
        echo "    ✓ $uuid"
        count=$((count + 1))
    else
        echo -e "    \033[33m- $uuid 未安装，跳过\033[0m"
    fi
done
echo "    共汉化 ${count} 个插件"

echo ""
echo -e "\033[32m汉化完成! 原文件已备份到: $backup_root\033[0m"
echo "请重新启动 Royal TSX。"

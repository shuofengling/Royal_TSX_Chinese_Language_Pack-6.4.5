# Royal TSX 中文汉化包（适配 6.4.5）

基于 [liuze 的 6.0.2 汉化包](https://github.com/liuze/Royal_TSX_Chinese_Language_Pack) 更新，适配 **Royal TSX 6.4.5**（macOS）。

## 与 6.0.2 版汉化包的区别

1. **插件语言文件路径已变更**。6.0.2 时期插件的 `zh_Hans.lproj` 放在
   `Contents/Resources/`；6.4.5 已改为放在插件内嵌框架中：
   `Contents/Frameworks/<插件>.framework/Versions/A/Resources/zh_Hans.lproj/`。
   旧版 `install.sh` 的路径对 6.4.5 无效，本包已修正。

2. **插件语言文件格式有两种**，本包均已按各自格式生成：
   - XML plist（UTF-16）：RDP、File Transfer、Web、Windows Events、iTerm、VMware、
     PowerShell、Hyper-V、Windows Services、TeamViewer、Windows Processes、
     VNC (Screen Sharing)、VNC (Chicken)、Terminal Services
   - Apple `.strings`（UTF-16）：VNC (RoyalVNC)、ChickenVncFramework

3. **新增翻译 241 条**（6.0.2 → 6.4.5 之间新增的界面文案），全部人工翻译，无英文回退：
   主程序 57 条、插件 184 条。

4. **新增汉化对象**：VNC (RoyalVNC) 插件（32 条）、ChickenVncFramework（93 条），
   旧汉化包未覆盖。

5. **插件中心**：`pluginGallery.js` 不再整体替换旧版文件，而是在 6.4.5 原文件上
   做了最小改动 —— 保留 URL 语言参数逻辑，仅在非德语时强制使用中文。

## 使用方法

```bash
# 1. 退出 Royal TSX（⌘Q）
# 2. 执行安装脚本
./install.sh
# 3. 重新启动 Royal TSX
```

安装脚本会自动检测应用路径、备份被覆盖的原文件（备份位于
`~/RoyalTSX_zh_backup/<时间戳>/`），并汉化主程序、插件中心、入门简介与全部已安装插件。

## 目录结构

```
Main Application/zh_Hans.lproj/Localizable.strings      主程序
Plugins/<UUID>.plugin/Contents/Frameworks/...           各插件框架
PluginGallery/                                          插件中心
GettingStarted/index.htm                                入门简介
install.sh                                              安装脚本
```

## 注意事项

- 修改应用包内容会使代码签名封条失效（`codesign --verify` 会报
  `a sealed resource is missing or invalid`）。实测不影响启动与使用，**无需重新签名**。
- Royal TSX 通过 Sparkle 自动更新后会覆盖应用包，汉化需要重新执行本脚本。
- 插件更新（插件中心内更新）同样会覆盖对应插件的汉化文件，需重新安装。

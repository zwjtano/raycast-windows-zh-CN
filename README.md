# Raycast Windows 汉化

**Raycast 2.17.1.0 仅支持插件汉化。** 此版本会拒绝旧版主程序汉化的启动配置。若升级后无法启动，请先用原汉化包的“卸载汉化.cmd”恢复。

[下载插件汉化包](https://github.com/zwjtano/raycast-windows-zh-CN/releases/tag/plugins-v1.0.0) · [macOS 版](https://github.com/zwjtano/raycast-macos-zh-CN)

完整解压，双击“安装插件汉化.cmd”。卸载时双击“卸载插件汉化.cmd”。插件新增或更新后需重新运行安装。

仅处理[支持列表](docs/extensions.md)中已安装插件的部分界面文字。主界面、设置和商店仍为原文。已在 Windows x64 的 Google Search 插件上验证文件替换和恢复。

## 旧版主程序汉化

[2.13.1.0 专用包](https://github.com/zwjtano/raycast-windows-zh-CN/releases/tag/v2.13.1.0-r1) 仅适用于 Microsoft Store 版 Raycast 2.13.1.0 x64。下方说明和截图仅适用于该版。

## 安装与卸载

1. 下载并完整解压。更新前先运行新版包内的 `卸载汉化.cmd`。
2. 从托盘退出 Raycast，双击 `安装汉化.cmd`，允许管理员授权。
3. 正常打开 Raycast 即可。

卸载：双击 `卸载汉化.cmd`。遇到问题可运行 `检查状态.cmd`。

## 汉化范围

涵盖 Windows 热门榜前十页的 [100 个插件](docs/extensions.md)，插件需自行安装。部分动态内容和托盘菜单仍为英文。

![Raycast 中文商店](docs/screenshots/windows-store.png)

![Raycast 中文主界面](docs/screenshots/windows-main.png)

## Windows 插件移植

[哔哩哔哩搜索中文版](https://github.com/zwjtano/raycast-windows-zh-CN/releases/tag/bilibili-search-windows-v1.0.0) · [官方商店适配 PR](https://github.com/raycast/extensions/pull/32048)

## 注意

Raycast 更新后需使用对应版本的汉化包。本组件使用本机调试接口，仅支持单用户场景。插件修改有备份，卸载时恢复；手动修改冲突会提示处理。

[验证范围](docs/validation.md) · [第三方许可](THIRD-PARTY-NOTICES.md)

## 开发

`npm ci` → `npm test` → `npm run build` → `npm run package`

主程序包构建需安装 2.13.1.0。独立插件包使用 node tools/package-plugins.mjs 构建。

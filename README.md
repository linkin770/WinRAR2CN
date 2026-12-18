<div align="center">

# WinRAR 7.30 简体中文语言包

为英文原版 WinRAR 7.30（64 位）提供原生、纯净、可逆的简体中文界面。

![WinRAR 7.30](https://img.shields.io/badge/WinRAR-7.30.0-0078D4?style=flat-square)
![Windows x64](https://img.shields.io/badge/Windows-x64-0078D4?style=flat-square)
![简体中文](https://img.shields.io/badge/%E7%AE%80%E4%BD%93%E4%B8%AD%E6%96%87-zh--CN-d9534f?style=flat-square)
![lngcheck](https://img.shields.io/badge/lngcheck-6%2F6%20passed-2f855a?style=flat-square)

</div>

## 简介

**WinRAR 7.30 简体中文语言包**为英文原版 WinRAR 7.30 提供独立、可逆的界面本地化。译文以 RARLAB 面向翻译者提供的 7.30 英文语言模板为底稿，通过 WinRAR 原生 `.lng` 机制加载，不修改可执行文件，也不包含第三方中文版组件或广告模块。本仓库仅包含语言文件、脚本和文档，不分发 WinRAR 安装包。

<p align="center">
  <img src="./assets/preview.png" alt="WinRAR 7.30 简体中文界面预览" width="880">
</p>

## 主要特性

- **原生语言文件**：仅使用 WinRAR `.lng` 语言机制，不改动 `WinRAR.exe`、`Rar.exe`、`UnRAR.exe` 或 DLL 文件。
- **界面覆盖完整**：涵盖主窗口、菜单、工具栏、设置及各类对话框，以及资源管理器右键菜单、命令行文本和卸载界面。
- **安装自动校验**：安装脚本自动核对 SHA-256，写入运行语言文件，并同步默认压缩配置的中文名称。
- **可逆安装**：内置卸载脚本，可一键恢复英文界面及默认配置名称。
- **通过官方校验**：6 个语言文件全部通过 RARLAB `lngcheck` 校验。

## 快速开始

> [!IMPORTANT]
> 本语言包仅适用于 **WinRAR 7.30.0（64 位）**。请先安装官方英文原版，再运行汉化脚本。

### 安装

1. 如尚未安装 WinRAR，请先从 [WinRAR 官方下载页](https://www.win-rar.com/download-winrar.html) 获取并安装 **WinRAR 7.30（64 位）英文原版**；安装包 SHA-256 见[校验信息](#校验信息)。
2. 进入 [`WinRAR 7.30 简体中文语言包`](./WinRAR%207.30%20简体中文语言包/) 目录，双击 [`安装汉化.cmd`](./WinRAR%207.30%20简体中文语言包/安装汉化.cmd)。也可直接下载项目根目录的 [`WinRAR 7.30 简体中文语言包.zip`](./WinRAR%207.30%20简体中文语言包.zip) 解压使用。
3. 在 Windows 弹出的管理员权限提示中点击“是”，等待“汉化安装成功”提示。
4. 退出并重新打开 WinRAR。若资源管理器右键菜单仍为英文，请重启 Windows 资源管理器或注销后重新登录。

安装脚本会将 4 个运行语言文件写入 WinRAR 安装目录（默认 `C:\Program Files\WinRAR`），并将当前用户设置中 5 个默认压缩配置的显示名更新为中文。更多细节见 [`说明.txt`](./WinRAR%207.30%20简体中文语言包/说明.txt)。

### 还原为英文

双击 [`卸载汉化.cmd`](./WinRAR%207.30%20简体中文语言包/卸载汉化.cmd) 并按提示确认管理员权限。脚本只会删除与语言包哈希一致的运行语言文件，并将仍为中文默认名的压缩配置恢复为英文原名。随后重新打开 WinRAR 即可。

## 文件说明

### 语言文件

| 文件 | 对应组件 | 覆盖内容 |
| --- | --- | --- |
| `winrar.lng` | WinRAR 主程序 | 主界面、菜单、工具栏、设置、压缩/解压/信息等对话框及提示 |
| `rarext.lng` | 资源管理器扩展 | 右键菜单和压缩包属性窗口 |
| `rar.lng` | `Rar.exe` | 命令行帮助、运行提示与日志文本 |
| `uninstall.lng` | 安装/卸载程序 | 安装、卸载相关界面文字 |
| `setup.lng` | 安装器 | 安装界面译文模板，随包提供，未嵌入安装器 |
| `sfx.lng` | 自解压模块 | 自解压界面译文模板，随包提供，未嵌入 `.SFX` 模块 |

`winrar.lng`、`rarext.lng`、`rar.lng`、`uninstall.lng` 由安装脚本写入 WinRAR 安装目录并生效；`setup.lng` 与 `sfx.lng` 为扩展译文模板，未合并进任何二进制文件。

**未包含**：`WinRAR.chm` 内置帮助、`ReadMe.txt`、`WhatsNew.txt` 等随附文档及 `.SFX` 自解压模块内嵌界面仍为英文原版；压缩算法、命令行开关、格式名等技术标识保持原样。

### 脚本与文档

| 文件 | 用途 |
| --- | --- |
| `安装汉化.cmd` / `install.ps1` | 一键安装或修复汉化，自动校验文件哈希 |
| `卸载汉化.cmd` / `uninstall.ps1` | 一键卸载汉化，恢复英文界面及默认配置名称 |
| `说明.txt` | 详细安装位置、可逆方案与注意事项 |
| `lngcheck校验结果.txt` | RARLAB `lngcheck` 原始校验记录 |

## 目录结构

```text
winrar2cn/
├── README.md
├── assets/
│   └── preview.png
├── WinRAR 7.30 简体中文语言包.zip
└── WinRAR 7.30 简体中文语言包/
    ├── winrar.lng
    ├── rarext.lng
    ├── rar.lng
    ├── uninstall.lng
    ├── setup.lng
    ├── sfx.lng
    ├── 安装汉化.cmd
    ├── 卸载汉化.cmd
    ├── install.ps1
    ├── uninstall.ps1
    ├── 说明.txt
    └── lngcheck校验结果.txt
```

## 校验信息

全部 6 个语言文件均已通过 RARLAB 官方 `lngcheck`（WinRAR 7.30，2026-12-11 构建）校验，完整输出见 [`lngcheck校验结果.txt`](./WinRAR%207.30%20简体中文语言包/lngcheck校验结果.txt)。

<details>
<summary><strong>SHA-256 校验值</strong></summary>

```text
winrar.lng     5661271DC64BAC3756263B9EC44E569BCF804FFF0F5A8426C3C0535B7A051409
rarext.lng     F18FAB98D8A908A80CC5A37667B01A0AF63B700FAE1793A2EA085A962F9872DD
rar.lng        0A0B3A1C27C2CC773F5C6E942B12EC4340A1E700D6FA53BEC2448A7B01C62911
uninstall.lng  71401833102D7CDBD1ECB8BD56E1F458051A71D10D62D1876F8385DB8D2FD4B6
setup.lng      737D962285A2A7D8B7970554ACD3236BA6C399C6B7BBA9D6A09F046BD4224761
sfx.lng        F179966760B203A406601326338A06046DAA175DB491ADD19DD8F8A1BBF5B07B
```

官方英文 WinRAR 7.30（64 位）安装包 SHA-256（供自行下载后核对，本仓库不分发安装包）：

```text
A0961E74AE298A3858B7CF5FF48B4E083E67C231342ADFFD02D352A717154383
```

</details>

## 注意事项

- 语言模板与 WinRAR 版本相关。本语言包仅适用于 **WinRAR 7.30.0（64 位）**，不保证兼容其他版本；升级到新版本后需使用对应版本的模板重新翻译。
- WinRAR 重装或升级后，如语言文件丢失，可重新运行 `安装汉化.cmd` 恢复中文界面（仅限同版本 7.30）。
- 安装或卸载后，请重新启动 WinRAR 使界面设置生效；如果资源管理器右键菜单仍显示英文，请重启资源管理器或注销后重新登录。

## 版权与声明

- 本项目为非官方界面本地化项目，与 RARLAB、win.rar GmbH 无隶属或授权关系。
- WinRAR、RAR 及相关程序、文档和商标的权利归其各自权利人所有。
- 本项目仅提供界面译文和安装脚本，不包含破解、注册码或授权绕过工具，不改变 WinRAR 的试用或注册状态。
- 本仓库不包含、也不分发 WinRAR 官方安装包。请从官方渠道获取安装包，并遵守其随附的 EULA。

译文基于 RARLAB 提供的英文语言模板制作。感谢 RARLAB 提供的翻译模板与校验工具。

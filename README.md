# MPV Duke Enhanced Extra · 非官方社区更新版

本项目在 **Duke Fox 于 2025 年 12 月提供的旧版 Extra 完整整合包** 上更新组件、修复兼容性问题。原整合、界面设计和快捷键方案由 Duke Fox 提供。社区维护者为 JahsehXL，版本号仅用于区分本仓库的发布。

**[下载 Windows x64 完整便携包](https://github.com/JahsehXL/MPV-Duke-Enhanced-Extra-Community/releases/latest)** · [原作者介绍与更新日志](https://blog.dukefox.com/p/1cc9.html) · [原版下载目录](https://box.narukami.work/%E7%A7%BB%E5%8A%A8%E4%BA%91%E7%9B%98/%E8%BD%AF%E4%BB%B6/MPV%20Duke%20Enhanced)

## 下载与使用

1. 在 Release 的 Assets 中下载全部 7 个分卷（`.7z.001` 到 `.7z.007`，共约 2.91 GiB），放进同一目录，保留原文件名。GitHub 自动生成的 Source code 仅包含仓库资料。
2. 用 [7-Zip](https://www.7-zip.org/) 打开第一卷 `.7z.001`，选择解压。其余分卷会自动接续。建议预留 8 GB 空间。
3. 在解出的 `MPV-Duke-Enhanced-Extra` 目录运行 `mpv.exe`。完整包已含 Python、VapourSynth、插件、模型、着色器和配置，无需下载旧版。已有自定义配置的用户请先解压到新目录，避免覆盖个人设置。

可下载同一 Release 的 `SHA256SUMS.txt`，在分卷目录打开 PowerShell 校验。每卷都应显示 OK。

```powershell
Get-Content .\SHA256SUMS.txt | ForEach-Object {
    $hash, $name = $_ -split '  ', 2
    if ((Get-FileHash -LiteralPath $name -Algorithm SHA256 -ErrorAction Stop).Hash -ne $hash) {
        throw "SHA-256 mismatch $name"
    }
    "OK $name"
}
```

## 2026.12.14 更新记录

| 组件 | 原包 | 社区更新 |
| --- | --- | --- |
| [mpv · zhongfly](https://github.com/zhongfly/mpv-winbuild/releases/tag/2026-12-13-55de5f1627) | v0.40.0-489-g95c7599c4 | v0.42.0-275-g55de5f162 |
| [uosc · MPV_PlayKit 分支](https://github.com/hooke007/mpv_PlayKit/tree/a2f81bc123d6fe773c2bda12e06d01879600f63e/portable_config/scripts/uosc) | 5.12.0 定制版 | 5.12.1，保留 Duke Fox 的中文控件、弹幕按钮及 thumbfast |
| [uosc_danmaku](https://github.com/Tony15246/uosc_danmaku/releases/tag/v2.1.0) | 2.0.0 | 2.1.0，更新弹幕接口、排布和延迟菜单 |
| [thumbfast](https://github.com/po5/thumbfast/tree/330d25ff55c749046051370a2afe5cd045e8f9fe) | 9deb073 定制版 | 保留原有快捷键，移植管道输入检查 |
| [yt-dlp](https://github.com/yt-dlp/yt-dlp/releases/tag/2026.12.12) | 2025.12.08 | 2026.12.12 |
| [mpv360](https://github.com/kasper93/mpv360/tree/cc5d9dd6a5e183e813741f5edb66d2f07b56b0d3) | 随包版本 | cc5d9dd，修复投影判断和着色器路径处理 |

**倍速**　按 `]` 在 1、1.2、1.5、2、2.5、3、3.5、4 倍之间循环，按 `[` 逆向循环，按 `\` 恢复 1 倍。其他快捷键见 `portable_config/input_uosc.conf`。

**启动兼容性**　Windows 默认忽略路径大小写，新内核会尝试把便携 Python 的 Scripts 目录中的工具当作 mpv 脚本加载。通过 [portable-loader.lua](portable-loader.lua) 将自动扫描范围限定在 portable_config/scripts，保留 Python 3.14.2、VapourSynth R73 及原有插件、模型和着色器。

## 原包与验证

底包为作者下载目录中的 `MPV-Duke-Enhanced-Extra.7z`，目录标注日期为 2025-12-15。原始文件共 2,650,339,067 字节，SHA-256 与作者发布的 hash.txt 一致。

```text
E9A7DE8582F86AA230385FB52322BB39D9F4B96375F52B60E3B3E54CD94337AF
```

从原始压缩包解出后按 [文件变更清单](changes.csv) 替换 27 个文件、新增 1 个文件。清单中 old 和 new 为修改前后的 SHA-256，空值表示新增。未从维护者的日常使用目录复制播放历史、缓存或个人设置。

相同更新文件在 RTX 4060 Laptop GPU 上验证了 H.264 播放、D3D11VA 硬解、WASAPI 输出、缩略图、中文弹幕菜单、本地 XML 弹幕、双向倍速、着色器和 MVTools 补帧。720p RIFE RTX 在独立测试副本上实现了 24 → 48 FPS。首次构建 TensorRT 引擎可能需要几分钟。在线弹幕服务、各视频网站和全部 AI 预设未逐项验证。

## 来源及许可

感谢 Duke Fox、[mpv](https://github.com/mpv-player/mpv)、[uosc](https://github.com/tomasklaen/uosc)、[VapourSynth](https://github.com/vapoursynth/vapoursynth) 及表中各上游项目。完整包保留原有许可文件和署名。各组件、字体、模型及运行库分别适用其原有许可，本仓库不对第三方内容授予统一许可。

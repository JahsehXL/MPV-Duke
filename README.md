# MPV Duke Enhanced · 普通版与 Extra

基于 **Duke Fox 在 2025 年 12 月发布的两个旧版完整整合包** 分别更新和修复。原整合、界面和快捷键方案由 Duke Fox 提供，JahsehXL 维护此非官方社区版。

[原作者介绍与更新日志](https://blog.dukefox.com/p/1cc9.html) · [原版下载目录](https://box.narukami.work/%E7%A7%BB%E5%8A%A8%E4%BA%91%E7%9B%98/%E8%BD%AF%E4%BB%B6/MPV%20Duke%20Enhanced)

## 下载 Windows x64 完整包

**[夸克网盘下载 · 普通版和 Extra](https://pan.quark.cn/s/cb3b1b2f899e?pwd=aekg)**　提取码 `aekg`

夸克网盘里的两个版本都是单个 `.7z` 完整包。任选一个下载并解压，运行 `mpv.exe` 即可。只有从 GitHub 下载 Extra 时才需要集齐 7 个分卷。

| 版本 | GitHub 下载 | 怎么选 |
| --- | --- | --- |
| **Enhanced 普通版** | [单文件下载 · 218.8 MiB](https://github.com/JahsehXL/MPV-Duke/releases/download/v2026.12.14/MPV-Duke-Enhanced-Community-2026.12.14.7z) | 日常播放、弹幕、硬解、MVTools 补帧、RIFE DX12 补帧和 UAI DX12 超分 |
| **Enhanced Extra** | [下载全部 7 卷 · 2.91 GiB](https://github.com/JahsehXL/MPV-Duke/releases/tag/v2026.12.14) | 普通版全部功能，另含 RIFE RTX 补帧、UAI RTX 超分及更多滤镜预设 |

**日常看视频选普通版即可。** 即使使用 NVIDIA 显卡，也能在普通版中使用 D3D11VA 硬解。需要 TensorRT 加速的 RTX 预设时再选 Extra。

### 为什么体积相差这么大？

对比作者的两个原始压缩包，Extra 多出 82 个文件。70 个在 vs-plugins 目录，主要是 CUDA、cuDNN、TensorRT 等运行库和插件。另有 12 个 VapourSynth 预设，涉及补帧、超分、降噪和反交错。两版都有便携 Python、VapourSynth、uosc、弹幕、缩略图和相同的着色器文件。

### 怎么用

- **普通版**　用 [7-Zip](https://www.7-zip.org/) 解压单个 `MPV-Duke-Enhanced-Community-2026.12.14.7z`。
- **Extra（GitHub 分卷版）**　将文件名带 `Extra` 的 `.7z.001` 至 `.7z.007` 全部放入同一目录，打开第一卷解压。
- 任选一版，运行解出目录里的 `mpv.exe`。无需旧版，也无需额外安装 Python。升级时建议解压到新目录以保留个人设置。GitHub 自动生成的 Source code 仅含仓库资料。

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

## 底包与测试范围

普通版来自 `MPV-Duke-Enhanced.7z`，Extra 来自 `MPV-Duke-Enhanced-Extra.7z`。两个版本各自保留原包的启动文字、配置和滤镜菜单，分别替换 27 个文件并新增一个脚本加载器。详见[变更文件列表](changes.csv)。

普通版从成品压缩包解出后，在 RTX 4060 Laptop GPU 上实测 D3D11VA 硬解、时间轴缩略图、本地 XML 弹幕和双向八档倍速。MVTools、RIFE DX12 均将 24 帧视频补至约 48 帧，UAI DX12 将 768 × 432 放大至 1536 × 864。Extra 另测了 RIFE RTX 补帧。在线弹幕搜索、各视频网站和全部 AI 预设未逐项验证。

## 来源及许可

感谢 Duke Fox、[mpv](https://github.com/mpv-player/mpv)、[uosc](https://github.com/tomasklaen/uosc)、[VapourSynth](https://github.com/vapoursynth/vapoursynth) 及表中各上游项目。完整包保留原有许可文件和署名。各组件、字体、模型及运行库分别适用其原有许可，本仓库不对第三方内容授予统一许可。

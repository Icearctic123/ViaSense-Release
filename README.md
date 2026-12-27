# ViaSense 可运行作品

ViaSense 是面向低视力人群的 Android 出行辅助原型。解压后，请先阅读《安装与运行说明》，再在 Android 设备上安装 `ViaSense-debug.apk`。出行助手网关位于 `gateway/` 目录。

该原型用于演示，实际出行时请勿依赖它判断通行安全。

## 下载和还原

1. [下载全部分卷](https://github.com/Icearctic123/ViaSense-Release/archive/refs/heads/main.zip)，解压仓库压缩包。请保留 `parts` 目录和其中的 22 个文件。
2. **Windows** 下双击 `restore.cmd`，看到 `Verified ViaSense.zip` 即表示已合并并通过 SHA-256 校验。若合并中断，请在重新解压的空目录中重试。
3. **macOS 或 Linux** 下可在仓库根目录运行以下命令，核对下方 SHA-256 后再解压。

```sh
cat parts/ViaSense.zip.[0-9][0-9][0-9] > ViaSense.zip
shasum -a 256 ViaSense.zip
```

还原的 `ViaSense.zip` 与原始 `ViaSense_可运行作品.zip` 内容相同。解压它即可取得安装包和说明。

## 文件校验

原始 ZIP 共 182,674,920 字节。SHA-256 为

```text
767561a5ee766d63415488c7d0d5164010eb76304b81be178c17a4fa1989b193
```

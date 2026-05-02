# homebrew-tap

这个目录是你自有 Homebrew tap 的骨架。

建议你后续把它单独放到一个公开仓库，并命名为：

```text
homebrew-tap
```

如果你的 GitHub 用户名是 `YOUR_GITHUB_USERNAME`，发布后用户的安装方式会是：

```bash
brew tap YOUR_GITHUB_USERNAME/tap
brew install lsusb-iokit
```

## 目录结构

- `Formula/`：每个工具一个 formula
- `templates/`：后续新工具可复用的模板

## 当前包含

- `Formula/lsusb-iokit.rb`
  当前这个 macOS 原生 USB 列表工具的示例 formula

## 发布步骤

1. 创建一个新仓库，仓库名建议叫 `homebrew-tap`
2. 把这个目录里的内容推到那个仓库根目录
3. 给你的工具仓库打 release tag，比如 `v0.1.0`
4. 上传源码归档，或直接使用 GitHub release 自动生成的 tarball
5. 计算 tarball 的 SHA256
6. 把 formula 里的占位符替换成真实值
7. 提交后用户就能通过 `brew tap ...` + `brew install ...` 安装

## 计算 SHA256

下载 release tarball 后执行：

```bash
shasum -a 256 your-source.tar.gz
```

## 维护建议

- 每个工具尽量单独一个源码仓库
- tap 仓库只放 Homebrew formula，不放工具源码
- 公式名尽量避免和 `homebrew/core` 已有公式重名
- 更新版本时只改 `url`、`sha256` 和必要的构建逻辑

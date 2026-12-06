# 仓库规则

本仓库是 Homebrew Tap，配方位于 `Formula/`。

1. 更新配方前，确认上游 Release 已公开，并按 `SHA256SUMS.txt` 逐一核对各平台发布包的 SHA-256。
2. 安装时移除发布包附带的便携 `data/`，维护 `caveats` 中的升级与迁移说明。
3. 在 `test do` 中断言安装后的 `libexec/"data"` 既不存在，也不是符号链接。
4. 本地运行 `python scripts/check_tap.py` 和 `git diff --check`。有 Ruby 时，对每个配方运行 `ruby -c <文件>`。

未经授权禁止推送。

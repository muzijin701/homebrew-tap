# 仓库规则

本仓库是 Homebrew Tap，配方位于 `Formula/`。

1. 定时自动更新（`.github/workflows/update-formulae.yml`）持续运行；`scripts/update_releases.py` 仅负责更新 Homebrew 配方（`Formula/*.rb`）的版本号、下载地址与校验值。
2. 更新配方前，确认上游 Release 已公开，并按 `SHA256SUMS.txt` 逐一核对各平台发布包的 SHA-256。
3. 四个自研 CLI 工具均已切换为不含 `data/` 的统一发布包（默认数据目录 `~/.<主命令名>/`，支持 `--data-dir` 与 `--paths`），配方 `install` 不再调用 `Dir.rmdir("data")`。
4. 所有配方的 `test do` 永久保留 `--version`、`--paths` 以及对 `libexec/"data"` 既不存在、也不是符号链接的断言；`scripts/check_tap.py` 负责离线检查。
5. GitHub Actions 工作流引用外部 Action 时统一固定为 40 位完整提交 SHA，并在行尾注明 `# vX` 版本注释。
6. 本地运行 `python scripts/check_tap.py`、`python -B scripts/test_update_releases.py` 和 `git diff --check`。有 Ruby 时，对每个配方运行 `ruby -c <文件>`。

未经明确授权禁止推送。

# 仓库规则

本仓库是 Homebrew Tap，配方位于 `Formula/`。

1. 定时自动更新（`.github/workflows/update-formulae.yml`）在过渡期内照常运行；`scripts/update_releases.py` 仅负责更新 Homebrew 配方（`Formula/*.rb`）的版本号、下载地址与校验值。
2. 更新配方前，确认上游 Release 已公开，并按 `SHA256SUMS.txt` 逐一核对各平台发布包的 SHA-256。
3. 过渡期逐配方切换：仍指向旧版发布包（含空 `data/` 目录）的配方保留在 `scripts/check_tap.py` 的 `BUNDLED_DATA_FORMULAE` 中，并在 `install` 中保留 `Dir.rmdir("data")` 清理逻辑；待某个上游工具发布不含 `data/` 的新版并同步后，移除对应配方的 `Dir.rmdir("data")`、从 `BUNDLED_DATA_FORMULAE` 中移出该配方，并同步更新 `caveats` 中的数据目录与迁移说明（全部切换完成后移除该旧校验）。
4. 所有配方的 `test do` 永久保留对 `libexec/"data"` 既不存在、也不是符号链接的两项断言。对应上游新版发布后，为 `wx-mini-video.rb` 与 `wechat-channels-downloader.rb` 补齐 `--version` 与 `--paths` 测试，并在核对校验值后为 `seu-reserve.rb` 添加 Linux `arm64` 配方区块。
5. GitHub Actions 工作流引用外部 Action 时统一固定为 40 位完整提交 SHA，并在行尾注明 `# vX` 版本注释。
6. 本地运行 `python scripts/check_tap.py`、`python -B scripts/test_update_releases.py` 和 `git diff --check`。有 Ruby 时，对每个配方运行 `ruby -c <文件>`。

未经授权禁止推送。

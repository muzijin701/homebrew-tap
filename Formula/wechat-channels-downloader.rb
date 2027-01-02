class WechatChannelsDownloader < Formula
  desc "WeChat Channels video and image post downloader TUI"
  homepage "https://github.com/muzijin701/wechat-channels-downloader"
  version "0.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.4.0/wechat-channels-downloader-0.4.0-macos-arm64.tar.gz"
      sha256 "a037666e05e770c9ee1731a057610e224ef0c0a598361652db49eefde5290d72"
    end
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.4.0/wechat-channels-downloader-0.4.0-macos-x86_64.tar.gz"
      sha256 "2198c6e77c15f3f9ee5ec862229a5af92e8ac6501a9b0c527e9a7d9bc1d5d695"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.4.0/wechat-channels-downloader-0.4.0-linux-x86_64.tar.gz"
      sha256 "36706332db6309999e80eb4aedf968eb3b8c04f63e4393a011d04158625e3d44"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wechat-channels-downloader"
    bin.install_symlink libexec/"wechat-channels-downloader" => "wcd"
  end

  def caveats
    <<~EOS
      Data is stored in ~/.wechat-channels-downloader/ by default (override with --data-dir <path>; inspect with wcd --paths).
      Existing config.json v1 upgrades in place automatically on startup.
      If migrating from a legacy portable data/ folder, see
        https://github.com/muzijin701/wechat-channels-downloader/blob/main/docs/upgrade.en.md
    EOS
  end

  test do
    assert_predicate bin/"wechat-channels-downloader", :executable?
    assert_predicate bin/"wcd", :executable?
    assert_match version.to_s, shell_output("#{bin}/wcd --version")
    assert_match ".wechat-channels-downloader", shell_output("#{bin}/wcd --paths")
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
    refute_predicate libexec/"downloads", :exist?
    refute_predicate libexec/"downloads", :symlink?
  end
end

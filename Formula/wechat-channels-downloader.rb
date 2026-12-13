class WechatChannelsDownloader < Formula
  desc "WeChat Channels video and image post downloader TUI"
  homepage "https://github.com/muzijin701/wechat-channels-downloader"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.3.0/wechat-channels-downloader-0.3.0-macos-arm64.tar.gz"
      sha256 "fe331204135cf00321ccca243300878da844501d791393190e88767836608002"
    end
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.3.0/wechat-channels-downloader-0.3.0-macos-x86_64.tar.gz"
      sha256 "e4855052f411e67f19c6288ff0b4b0d38570b0d0175163529d8c68eda38e97c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.3.0/wechat-channels-downloader-0.3.0-linux-x86_64.tar.gz"
      sha256 "ba3da2a93a5e0256d61672a7448fb59d3c1d0f34acfd16e88b5820d3ee3eb5c8"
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

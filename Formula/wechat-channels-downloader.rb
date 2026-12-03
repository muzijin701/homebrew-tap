class WechatChannelsDownloader < Formula
  desc "Portable TUI for downloading WeChat Channels videos and image posts"
  homepage "https://github.com/muzijin701/wechat-channels-downloader"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.2.1/wechat-channels-downloader-0.2.1-macos-arm64.tar.gz"
      sha256 "bdf8dd354f257159160516ef8068407f5dac5c96b3d3a1c5c6309101e0346af7"
    end
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.2.1/wechat-channels-downloader-0.2.1-macos-x86_64.tar.gz"
      sha256 "933f94a7731a90441be7a46ef2e01aaac58f7fda3d67feed83c0f85de2e408ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.2.1/wechat-channels-downloader-0.2.1-linux-x86_64.tar.gz"
      sha256 "f007ddfdf9896be8da5e282e724157092d1d3ef264dc6b2c627f2d98a3726878"
    end
  end

  def install
    # Remove only the empty directory shipped for portable mode.
    if File.exist?("data") || File.symlink?("data")
      odie "Expected an ordinary bundled data directory" unless File.directory?("data") && !File.symlink?("data")
      Dir.rmdir("data")
    end
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wechat-channels-downloader"
    bin.install_symlink libexec/"wechat-channels-downloader" => "wcd"
  end

  def caveats
    <<~EOS
      Login state and downloads are stored in:
        ~/.wechat-channels-downloader
      Existing Homebrew data remains in:
        #{var}/wechat-channels-downloader/data
        #{var}/wechat-channels-downloader/downloads
      Copy any data you want to keep manually; it is not migrated automatically.
      Migration guide: https://github.com/muzijin701/wechat-channels-downloader/blob/main/docs/upgrade.en.md
      Run `wechat-channels-downloader` (or `wcd`) in Terminal.
      On macOS (unsigned build), you can also launch the app bundle via:
        open #{opt_libexec}/wechat-channels-downloader.app
    EOS
  end

  test do
    assert_predicate bin/"wechat-channels-downloader", :executable?
    assert_predicate bin/"wcd", :executable?
    %w[data downloads].each do |dir_name|
      path = libexec/dir_name
      refute_predicate path, :exist?
      refute_predicate path, :symlink?
    end
  end
end

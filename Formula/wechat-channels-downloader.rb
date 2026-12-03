class WechatChannelsDownloader < Formula
  desc "Portable TUI for downloading WeChat Channels videos and image posts"
  homepage "https://github.com/muzijin701/wechat-channels-downloader"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.2.1/wechat-channels-downloader-0.2.1-macos-arm64.tar.gz"
      sha256 "25d2af695477f8304f95ecdb7981bdc9e162987d55c0b8b3a09fa48f4beea6a4"
    end
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.2.1/wechat-channels-downloader-0.2.1-macos-x86_64.tar.gz"
      sha256 "b29bc879ee391da06ed42f5be79532d42f5071b09b539a3f28dc3bcce16aab46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/wechat-channels-downloader/releases/download/v0.2.1/wechat-channels-downloader-0.2.1-linux-x86_64.tar.gz"
      sha256 "589434cae89e299d446006c4f85e503eadfe532f2ff22cb8bd7d8a35247d7598"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wechat-channels-downloader"
    bin.install_symlink libexec/"wechat-channels-downloader" => "wcd"
  end

  def post_install
    %w[data downloads].each do |dir_name|
      path = libexec/dir_name
      rm_rf path if path.exist? || path.symlink?
    end
  end

  def caveats
    <<~EOS
      Login state and downloads are stored in:
        ~/.wechat-channels-downloader
      Existing Homebrew data remains in:
        #{var}/wechat-channels-downloader/data
        #{var}/wechat-channels-downloader/downloads
      Copy any data you want to keep manually; it is not migrated automatically.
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

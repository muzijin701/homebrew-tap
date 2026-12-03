class WxMiniVideo < Formula
  desc "WeChat Mini Program media sniffer and downloader TUI (macOS preview)"
  homepage "https://github.com/muzijin701/wx-mini-video"
  url "https://github.com/muzijin701/wx-mini-video/releases/download/v0.3.1/wx-mini-video-0.3.1-macos-universal-unsigned.zip"
  version "0.3.1"
  sha256 "f486e024929416bc0cf2793cdc9f8cd56bbfa9ecd870640df60e651b3fcedc4a"
  license :cannot_represent

  depends_on :macos

  def install
    rm_rf "data"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wx-mini-video.app/Contents/MacOS/wx-mini-video"
    bin.install_symlink libexec/"wx-mini-video.app/Contents/MacOS/wx-mini-video" => "wxmv"
  end

  def caveats
    <<~EOS
      wx-mini-video macOS build is currently unsigned (preview).
      Configuration, certificates, logs and downloads are stored in ~/.wx-mini-video.
      After upgrading from v0.2.1 or earlier, reapply your settings in config.json
      and follow the prompts to trust the new local root CA.
      Run `wx-mini-video` (or `wxmv`) in Terminal, or open the app bundle:
        open #{opt_libexec}/wx-mini-video.app
    EOS
  end

  test do
    assert_predicate bin/"wx-mini-video", :executable?
    assert_predicate bin/"wxmv", :executable?
    refute_predicate libexec/"data", :exist?
  end
end

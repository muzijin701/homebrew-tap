class WxMiniVideo < Formula
  desc "WeChat Mini Program media sniffer and downloader TUI (macOS preview)"
  homepage "https://github.com/muzijin701/wx-mini-video"
  url "https://github.com/muzijin701/wx-mini-video/releases/download/v0.3.0/wx-mini-video-macos-universal-unsigned.zip"
  version "0.3.0"
  sha256 "49098cd0a9ec014f139331d36bd6dcbcb5b2431916454e8f8a7d216b5f62bff4"
  license :cannot_represent

  depends_on :macos

  def install
    libexec.install(Dir["*"] - ["data"])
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

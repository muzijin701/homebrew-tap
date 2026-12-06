class WxMiniVideo < Formula
  desc "WeChat Mini Program media sniffer and downloader TUI (macOS preview)"
  homepage "https://github.com/muzijin701/wx-mini-video"
  url "https://github.com/muzijin701/wx-mini-video/releases/download/v1.0.1/wx-mini-video-1.0.1-macos-universal-unsigned.zip"
  version "1.0.1"
  sha256 "c7d7bab7fa2b5e7c02fb9b41d55c249b7d497148f7dce346227a7e02a2635217"
  license "MIT"

  depends_on :macos

  def install
    # Remove only the empty directory shipped for portable mode.
    if File.exist?("data") || File.symlink?("data")
      odie "Expected an ordinary bundled data directory" unless File.directory?("data") && !File.symlink?("data")
      Dir.rmdir("data")
    end
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wx-mini-video.app/Contents/MacOS/wx-mini-video"
    bin.install_symlink libexec/"wx-mini-video.app/Contents/MacOS/wx-mini-video" => "wxmv"
  end

  def caveats
    <<~EOS
      This is an unsigned macOS preview. If macOS blocks it, see
        https://github.com/muzijin701/wx-mini-video/blob/main/docs/macos-usage.en.md
      Data is stored in ~/.wx-mini-video/.
      When upgrading from v0.2.1 or earlier, migrate your configuration manually
      and trust the certificate again.
    EOS
  end

  test do
    assert_predicate bin/"wx-mini-video", :executable?
    assert_predicate bin/"wxmv", :executable?
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
  end
end

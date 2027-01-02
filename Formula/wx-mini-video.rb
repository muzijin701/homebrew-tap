class WxMiniVideo < Formula
  desc "WeChat Mini Program media sniffer and downloader TUI (macOS preview)"
  homepage "https://github.com/muzijin701/wx-mini-video"
  url "https://github.com/muzijin701/wx-mini-video/releases/download/v2.0.1/wx-mini-video-2.0.1-macos-universal-unsigned.zip"
  version "2.0.1"
  sha256 "dae7e47643f8f3552b90a5b73535acb096551bd51de7bc1de056d09cf75636be"
  license "MIT"

  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wx-mini-video.app/Contents/MacOS/wx-mini-video"
    bin.install_symlink libexec/"wx-mini-video.app/Contents/MacOS/wx-mini-video" => "wxmv"
  end

  def caveats
    <<~EOS
      This is an unsigned macOS preview. If macOS blocks it, see
        https://github.com/muzijin701/wx-mini-video/blob/main/docs/macos-usage.en.md
      Data is stored in ~/.wx-mini-video/ by default (override with --data-dir <path>; inspect with wxmv --paths).
      Existing config.json v1 upgrades in place automatically on startup. Relative download.dir paths now anchor to the active data directory.
      If migrating from a legacy portable data/ folder, copy files manually; see
        https://github.com/muzijin701/wx-mini-video/blob/main/docs/user-guide.en.md
    EOS
  end

  test do
    assert_predicate bin/"wx-mini-video", :executable?
    assert_predicate bin/"wxmv", :executable?
    assert_match version.to_s, shell_output("#{bin}/wxmv --version")
    assert_match ".wx-mini-video", shell_output("#{bin}/wxmv --paths")
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
  end
end

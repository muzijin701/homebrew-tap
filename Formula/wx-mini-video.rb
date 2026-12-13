class WxMiniVideo < Formula
  desc "WeChat Mini Program media sniffer and downloader TUI (macOS preview)"
  homepage "https://github.com/muzijin701/wx-mini-video"
  url "https://github.com/muzijin701/wx-mini-video/releases/download/v2.0.0/wx-mini-video-2.0.0-macos-universal-unsigned.zip"
  version "2.0.0"
  sha256 "1ec0af726ee294faa4de4afe6d8bad2058e33b16e3183074279f7447d1ceb5b6"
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

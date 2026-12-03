class SeuReserve < Formula
  desc "SEU lecture reservation console (seu-reserve)"
  homepage "https://github.com/muzijin701/seu-lecture-reserve-http"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.1.1/seu-reserve-0.1.1-macos-arm64.tar.gz"
      sha256 "cf5c91630e4c8efb518b7325c6b4750d0b165e1333630984f1cc7056c749b152"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.1.1/seu-reserve-0.1.1-linux-x86_64.tar.gz"
      sha256 "765f4e15455c1e1df62ec723b768596c45b51d4b10309e1a408b3c4fb5617794"
    end
  end

  def install
    # Keep Homebrew installs clean in ~/.seu-reserve rather than inside Cellar.
    rm_rf "data"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"seu-reserve"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seu-reserve --version")
  end
end

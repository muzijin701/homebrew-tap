class SeuReserve < Formula
  desc "SEU lecture reservation console (seu-reserve)"
  homepage "https://github.com/muzijin701/seu-lecture-reserve-http"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.2.0/seu-reserve-0.2.0-macos-arm64.tar.gz"
      sha256 "1eb81cc9db540874b274a82db8c1c91889d08de734475f967d448d7a004bff6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.2.0/seu-reserve-0.2.0-linux-arm64.tar.gz"
      sha256 "50c41048e31ee7480ba8a84f68f6826d65ca18094064c4b69ed7aa14f2e8b355"
    end
    on_intel do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.2.0/seu-reserve-0.2.0-linux-x86_64.tar.gz"
      sha256 "a8350a60429eb2dd2aab99dce39f604e8ae0aeefbc5d8126901c441fe1641c30"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"seu-reserve"
  end

  def caveats
    <<~EOS
      Data is stored in ~/.seu-reserve/ by default (override with --data-dir <path>; inspect with seu-reserve --paths).
      Existing config.json v1 upgrades in place automatically on startup.
      If migrating from a legacy portable data/ folder, see
        https://github.com/muzijin701/seu-lecture-reserve-http/blob/main/docs/user-guide.en.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seu-reserve --version")
    assert_match ".seu-reserve", shell_output("#{bin}/seu-reserve --paths")
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
  end
end

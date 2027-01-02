class SeuReserve < Formula
  desc "SEU lecture reservation console (seu-reserve)"
  homepage "https://github.com/muzijin701/seu-lecture-reserve-http"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.2.1/seu-reserve-0.2.1-macos-arm64.tar.gz"
      sha256 "46aeb0f72cc046c13af14cb7d43d64cd3fc70d13adc66806c3c783d1c9e9533c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.2.1/seu-reserve-0.2.1-linux-arm64.tar.gz"
      sha256 "81b257ece1c42cfcd91eadc98824bdf67bc511123ecbaaf0ade96045aae5340a"
    end
    on_intel do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.2.1/seu-reserve-0.2.1-linux-x86_64.tar.gz"
      sha256 "27e444588af056bbead3378820c398c959780f0e500655046d808a6c5fda13cb"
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

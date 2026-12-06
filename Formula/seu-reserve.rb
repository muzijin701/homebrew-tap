class SeuReserve < Formula
  desc "SEU lecture reservation console (seu-reserve)"
  homepage "https://github.com/muzijin701/seu-lecture-reserve-http"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.1.1/seu-reserve-0.1.1-macos-arm64.tar.gz"
      sha256 "87cb392e3bd329f6d3ec00864b3aa4f788d7986d895eabef6ad078bc388635e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/seu-lecture-reserve-http/releases/download/v0.1.1/seu-reserve-0.1.1-linux-x86_64.tar.gz"
      sha256 "66a098e9aebc9ff4ac2623b275936f268c7df78f2c69397c92374df1b6952902"
    end
  end

  def install
    # Keep Homebrew installs clean in ~/.seu-reserve rather than inside Cellar.
    # Remove only the empty directory shipped for portable mode.
    if File.exist?("data") || File.symlink?("data")
      odie "Expected an ordinary bundled data directory" unless File.directory?("data") && !File.symlink?("data")
      Dir.rmdir("data")
    end
    libexec.install Dir["*"]
    bin.install_symlink libexec/"seu-reserve"
  end

  def caveats
    <<~EOS
      Data is stored in ~/.seu-reserve/.
      The old .env and state/ are incompatible. Back up your data directory before upgrading.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seu-reserve --version")
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
  end
end

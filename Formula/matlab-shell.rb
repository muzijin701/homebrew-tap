class MatlabShell < Formula
  desc "Interactive terminal MATLAB workspace (TUI)"
  homepage "https://github.com/muzijin701/matlab-shell"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.3.1/matlab-shell-0.3.1-macos-arm64.tar.gz"
      sha256 "a54d79c9afd86cf2100f9a622433f77429d581b71c8189de7cb402604fe8abe1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.3.1/matlab-shell-0.3.1-linux-x86_64.tar.gz"
      sha256 "bb90426aa02abe02e629c0dcc98700d5164373e43dd8a80178298314b093142b"
    end
  end

  def install
    # Remove only the empty directory shipped for portable mode.
    if File.exist?("data") || File.symlink?("data")
      odie "Expected an ordinary bundled data directory" unless File.directory?("data") && !File.symlink?("data")
      Dir.rmdir("data")
    end
    libexec.install Dir["*"]
    bin.install_symlink libexec/"msh"
    bin.install_symlink libexec/"matlab-shell"
  end

  def caveats
    <<~EOS
      Data is stored in ~/.matlab-shell/.
      MATLAB R2023b or later must be installed locally.
      For upgrades from v0.2.1 or earlier, see
        https://github.com/muzijin701/matlab-shell/blob/main/docs/user-guide.en.md#upgrading-older-versions
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/msh --version")
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
  end
end

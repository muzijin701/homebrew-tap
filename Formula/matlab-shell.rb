class MatlabShell < Formula
  desc "Interactive terminal MATLAB workspace (TUI)"
  homepage "https://github.com/muzijin701/matlab-shell"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.3.1/matlab-shell-0.3.1-macos-arm64.tar.gz"
      sha256 "f37ebbea84b52418f0de57482cac836652e7151ede51d2c3512779d99b60f151"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.3.1/matlab-shell-0.3.1-linux-x86_64.tar.gz"
      sha256 "4251e8e97b569cf41d916d08560f8946d33d597084fa0eb731d44ad3d455c048"
    end
  end

  def install
    rm_rf "data"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"msh"
    bin.install_symlink libexec/"matlab-shell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/msh --version")
  end
end
